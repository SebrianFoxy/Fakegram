import 'dart:async';
import 'dart:typed_data';
import 'package:fakegram/features/webrtc/data/datasources/signaling_datasource.dart';
import 'package:flutter/foundation.dart';
import '../models/signal_message.dart';
import 'peer_connection.dart';

class IncomingP2P {
  const IncomingP2P({
    required this.peerId,
    required this.data,
  });

  final String peerId;
  final Uint8List data;
}

class P2PConnectionState {
  const P2PConnectionState({
    required this.peerId,
    required this.isOpen,
  });

  final String peerId;
  final bool isOpen;
}

class PeerConnectionPool {
  PeerConnectionPool({
    required this.signaling,
    required this.getMyPeerId,
    required this.getMyUserId,
    this.connectionTimeout = const Duration(seconds: 30),
    this.pendingSignalTtl = const Duration(seconds: 30),
  }) {
    _signalingSubscription = signaling.incoming.listen(
      _onSignal,
      onError: (Object error, StackTrace stack) {
        debugPrint('[P2P] Signaling error: $error\n$stack');
      },
    );

    _cleanupTimer = Timer.periodic(const Duration(seconds: 10), (_) {
      _cleanupPendingSignals();
    });
  }

  final SignalingDatasource signaling;

  final Future<String> Function() getMyPeerId;

  final Future<String> Function() getMyUserId;

  final Duration connectionTimeout;

  final Duration pendingSignalTtl;

  final Map<String, PeerConnection> _peers = <String, PeerConnection>{};

  final Map<String, Future<void>> _pendingConnections = <String, Future<void>>{};

  final Map<String, List<_PendingSignal>> _pendingSignals =
  <String, List<_PendingSignal>>{};

  final Map<String, Timer> _disconnectTimers = <String, Timer>{};

  final Map<String, String> _peerIdToUserId = <String, String>{};

  final StreamController<IncomingP2P> _incoming = StreamController<IncomingP2P>.broadcast();

  final StreamController<P2PConnectionState> _stateChanges = StreamController<P2PConnectionState>.broadcast();

  final StreamController<String> _incomingOffers = StreamController<String>.broadcast();

  StreamSubscription<SignalMessage>? _signalingSubscription;

  Timer? _cleanupTimer;

  bool _disposed = false;

  Stream<IncomingP2P> get incoming => _incoming.stream;

  Stream<P2PConnectionState> get stateChanges => _stateChanges.stream;

  Stream<String> get incomingOffers => _incomingOffers.stream;

  List<String> get connectedPeers {
    return _peers.entries
        .where((entry) => entry.value.isOpen)
        .map((entry) => entry.key)
        .toList(growable: false);
  }

  bool hasConnection(String peerId) {
    return _peers.containsKey(peerId);
  }

  bool isConnected(String peerId) {
    final peer = _peers[peerId];
    if (peer == null) {
      return false;
    }
    return peer.isOpen;
  }

  bool hasAnyOpen() {
    for (final peer in _peers.values) {
      if (peer.isOpen) {
        return true;
      }
    }

    return false;
  }

  Future<void> connect(String remotePeerId, String remoteUserId) async {
    _ensureNotDisposed();

    final myPeerId = await getMyPeerId();

    if (remotePeerId == myPeerId) {
      throw ArgumentError('Cannot connect to yourself');
    }

    final existing = _peers[remotePeerId];

    if (existing != null) {
      if (existing.isOpen) {
        return;
      }
    }

    final existingPending = _pendingConnections[remotePeerId];

    if (existingPending != null) {
      return existingPending;
    }

    final future = _connectInternal(remotePeerId, remoteUserId);

    _pendingConnections[remotePeerId] = future;

    try {
      await future;
    } finally {
      if (identical(_pendingConnections[remotePeerId], future)) {
        _pendingConnections.remove(remotePeerId);
      }
    }
  }

  Future<void> _connectInternal(
      String remotePeerId,
      String remoteUserId,
      ) async {
    final existing = _peers[remotePeerId];

    if (existing != null) {
      if (existing.isOpen) {
        return;
      }

      await _removePeer(remotePeerId, sendBye: false);
    }

    final peer = await _createPeer(remotePeerId, remoteUserId);

    await peer.call();

    if (peer.isOpen) {
      return;
    }

    try {
      await peer.statusChanges
          .firstWhere(
            (status) {
          return status == PeerConnectionStatus.connected ||
              status == PeerConnectionStatus.failed ||
              status == PeerConnectionStatus.closed;
        },
      )
          .timeout(connectionTimeout);
    } on TimeoutException {
      debugPrint('[P2P][$remotePeerId] connect() timeout');

      await _removePeer(remotePeerId, sendBye: true, expectedPeer: peer);

      throw TimeoutException('P2P connection to $remotePeerId timed out');
    }

    if (!peer.isOpen) {
      await _removePeer(remotePeerId, sendBye: false, expectedPeer: peer);

      throw StateError('Failed to connect to $remotePeerId');
    }
  }

  Future<void> ensureConnected(String remotePeerId, String remoteUserId) async {
    if (isConnected(remotePeerId)) {
      return;
    }

    await connect(remotePeerId, remoteUserId);
  }

  Future<void> send(String peerId, Uint8List bytes) async {
    _ensureNotDisposed();

    debugPrint('🚨 POOL SEND peer=$peerId bytes=${bytes.length}');

    var peer = _peers[peerId];

    if (peer == null) {
      debugPrint('[POOL][$peerId] send: no open connection, reconnecting...');

      final userId = _peerIdToUserId[peerId];

      if (userId == null) {
        throw StateError('No P2P connection to $peerId');
      }

      await connect(peerId, userId);

      peer = _peers[peerId];
    } else if (!peer.isOpen) {
      debugPrint('[POOL][$peerId] send: no open connection, reconnecting...');

      final userId = _peerIdToUserId[peerId];

      if (userId == null) {
        throw StateError('No P2P connection to $peerId');
      }

      await connect(peerId, userId);

      peer = _peers[peerId];
    }

    if (peer == null) {
      throw StateError('No P2P connection to $peerId');
    }

    if (!peer.isOpen) {
      throw StateError('P2P connection to $peerId is not open');
    }

    try {
      await peer.send(bytes);
    } catch (e) {
      debugPrint('[POOL][$peerId] send failed, forcing reconnect: $e');

      await _removePeer(peerId, sendBye: false);

      final userId = _peerIdToUserId[peerId];

      if (userId == null) {
        rethrow;
      }

      await connect(peerId, userId);

      final retryPeer = _peers[peerId];

      if (retryPeer == null) {
        rethrow;
      }

      if (!retryPeer.isOpen) {
        rethrow;
      }

      await retryPeer.send(bytes);
    }
  }

  Future<void> disconnect(String peerId) async {
    await _removePeer(peerId, sendBye: true);
  }

  Future<void> resetAllConnections() async {
    if (_disposed) {
      return;
    }

    debugPrint('[POOL] Resetting all connections...');

    final peerIds = List<String>.from(_peers.keys);

    for (final peerId in peerIds) {
      final peer = _peers[peerId];

      if (peer != null) {
        try {
          await peer.forceClose(reason: 'lifecycle_resumed');
        } catch (e) {
          debugPrint('[POOL][$peerId] forceClose failed: $e');
        }
      }

      await _removePeer(peerId, sendBye: false);
    }
  }

  Future<PeerConnection> _createPeer(String remotePeerId, String remoteUserId,) async {
    debugPrint('[POOL] _createPeer: remotePeerId=$remotePeerId, remoteUserId=$remoteUserId');

    final myPeerId = await getMyPeerId();
    final myUserId = await getMyUserId();

    _peerIdToUserId[remotePeerId] = remoteUserId;

    final peer = PeerConnection(
      remotePeerId: remotePeerId,
      remoteUserId: remoteUserId,
      myPeerId: myPeerId,
      myUserId: myUserId,
      signaling: signaling,
      connectionTimeout: connectionTimeout,
    );

    _peers[remotePeerId] = peer;

    peer.messages.listen(
          (bytes) {
        if (_disposed) {
          return;
        }

        if (_incoming.isClosed) {
          return;
        }

        _incoming.add(
          IncomingP2P(
            peerId: remotePeerId,
            data: bytes,
          ),
        );
      },
      onError: (Object error, StackTrace stack) {
        debugPrint('[P2P][$remotePeerId] message stream error: $error\n$stack');
      },
    );

    peer.statusChanges.listen(
          (status) {
        if (_disposed) {
          return;
        }

        debugPrint('[POOL][$remotePeerId] status=$status');

        if (status == PeerConnectionStatus.connected) {
          _disconnectTimers.remove(remotePeerId)?.cancel();
          return;
        }

        if (status == PeerConnectionStatus.disconnected) {
          _disconnectTimers.remove(remotePeerId)?.cancel();

          _disconnectTimers[remotePeerId] = Timer(
            const Duration(seconds: 5),
                () {
              if (_disposed) {
                return;
              }

              if (_peers[remotePeerId] != peer) {
                return;
              }

              if (peer.status != PeerConnectionStatus.disconnected) {
                return;
              }

              debugPrint('[POOL][$remotePeerId] disconnected too long, removing');

              unawaited(
                _removePeer(
                  remotePeerId,
                  sendBye: false,
                  expectedPeer: peer,
                ),
              );
            },
          );

          return;
        }

        if (status == PeerConnectionStatus.failed ||
            status == PeerConnectionStatus.closed) {
          _disconnectTimers.remove(remotePeerId)?.cancel();

          if (_peers[remotePeerId] == peer) {
            unawaited(
              _removePeer(
                remotePeerId,
                sendBye: false,
                expectedPeer: peer,
              ),
            );
          }
        }
      },
      onError: (Object error, StackTrace stack) {
        debugPrint('[P2P][$remotePeerId] status stream error: $error\n$stack');
      },
    );

    peer.connectionChanges.listen(
          (isOpen) {
        if (_disposed) {
          return;
        }

        debugPrint(
          '[POOL][$remotePeerId] connectionChanges: isOpen=$isOpen',
        );

        if (!_stateChanges.isClosed) {
          _stateChanges.add(
            P2PConnectionState(
              peerId: remotePeerId,
              isOpen: isOpen,
            ),
          );
        }
      },
      onError: (Object error, StackTrace stack) {
        debugPrint(
          '[P2P][$remotePeerId] connection stream error: $error\n$stack',
        );
      },
    );

    await _replayPendingSignals(remotePeerId, peer);

    return peer;
  }

  Future<void> _onSignal(SignalMessage message) async {
    debugPrint('[P2P] _onSignal: kind=${message.kind}, sender=${message.senderId}, recipient=${message.recipientId}');
    if (_disposed) {
      return;
    }

    final myUserId = await getMyUserId();

    if (message.recipientId != myUserId) {
      debugPrint('[P2P] _onSignal: recipient mismatch ($myUserId)');
      return;
    }

    if (message.senderId == myUserId) {
      return;
    }

    final remotePeerId = message.senderPeerId;

    final remoteUserId = message.senderId;

    debugPrint('[P2P][$remotePeerId] signal=${message.kind}');

    try {
      switch (message.kind) {
        case SignalKind.handshakeRequest:
          await _handleHandshakeRequest(remoteUserId, remotePeerId);
        case SignalKind.handshakeResponse:
          break;
        case SignalKind.offer:
          await _handleIncomingOffer(
            remotePeerId,
            remoteUserId,
            message,
          );
        case SignalKind.answer:
          await _handleIncomingAnswer(
            remotePeerId,
            message,
          );
        case SignalKind.ice:
          await _handleIncomingIce(
            remotePeerId,
            message,
          );
        case SignalKind.bye:
          await _handleIncomingBye(remotePeerId);
      }
    } catch (e, stack) {
      debugPrint(
        '[P2P][$remotePeerId] Failed to process ${message.kind}: $e\n$stack',
      );
    }
  }

  Future<void> _handleHandshakeRequest(
      String remoteUserId,
      String remotePeerId,) async {
    final myPeerId = await getMyPeerId();
    final myUserId = await getMyUserId();

    await signaling.send(
      SignalMessage(
        senderId: myUserId,
        recipientId: remoteUserId,
        senderPeerId: myPeerId,
        recipientPeerId: remotePeerId,
        kind: SignalKind.handshakeResponse,
        data: {},
      ),
    );
  }

  Future<String> requestHandshake(String remoteUserId) async {
    final myPeerId = await getMyPeerId();
    final myUserId = await getMyUserId();

    final completer = Completer<String>();

    late StreamSubscription sub;
    sub = signaling.incoming.listen((msg) {
      if (msg.senderId == remoteUserId &&
          msg.kind == SignalKind.handshakeResponse) {
        sub.cancel();
        if (!completer.isCompleted) completer.complete(msg.senderPeerId);
      }
    });

    await signaling.send(
      SignalMessage(
        senderId: myUserId,
        recipientId: remoteUserId,
        senderPeerId: myPeerId,
        recipientPeerId: '',
        kind: SignalKind.handshakeRequest,
        data: {},
      ),
    );

    try {
      return await completer.future.timeout(const Duration(seconds: 10));
    } finally {
      await sub.cancel();
    }
  }

  Future<void> _handleIncomingOffer(
      String remotePeerId,
      String remoteUserId,
      SignalMessage message,
      ) async {
    final existing = _peers[remotePeerId];

    if (existing != null) {
      debugPrint(
        '[P2P][$remotePeerId] Replacing existing peer on new offer '
            '(status=${existing.status})',
      );

      await _removePeer(remotePeerId, sendBye: false, expectedPeer: existing);
    }

    final peer = await _createPeer(remotePeerId, remoteUserId);

    await peer.handleSignal(message);

    await _replayPendingSignals(remotePeerId, peer);

    if (!_incomingOffers.isClosed) {
      _incomingOffers.add(remotePeerId);
    }
  }

  Future<void> _handleIncomingAnswer(
      String peerId,
      SignalMessage message,
      ) async {
    final peer = _peers[peerId];

    if (peer == null) {
      _queueSignal(peerId, message);
      return;
    }

    await peer.handleSignal(message);
  }

  Future<void> _handleIncomingIce(
      String peerId,
      SignalMessage message,
      ) async {
    final peer = _peers[peerId];

    if (peer == null) {
      _queueSignal(peerId, message);
      return;
    }

    await peer.handleSignal(message);
  }

  Future<void> _handleIncomingBye(String peerId) async {
    debugPrint('[P2P][$peerId] Received bye');

    await _removePeer(peerId, sendBye: false);
  }

  void _queueSignal(String peerId, SignalMessage message) {
    final list = _pendingSignals.putIfAbsent(
      peerId,
          () => <_PendingSignal>[],
    );

    list.add(
      _PendingSignal(
        message: message,
        createdAt: DateTime.now(),
      ),
    );

    debugPrint(
      '[P2P][$peerId] Queued ${message.kind}. pending=${list.length}',
    );
  }

  Future<void> _replayPendingSignals(
      String peerId,
      PeerConnection peer,
      ) async {
    final pending = _pendingSignals.remove(peerId);

    if (pending == null) {
      return;
    }

    if (pending.isEmpty) {
      return;
    }

    for (final item in pending) {
      if (_disposed) {
        return;
      }

      if (_peers[peerId] != peer) {
        return;
      }

      try {
        await peer.handleSignal(item.message);
      } catch (e, stack) {
        debugPrint(
          '[P2P][$peerId] Failed to replay ${item.message.kind}: $e\n$stack',
        );
      }
    }
  }

  Future<void> _removePeer(
      String peerId, {
        required bool sendBye,
        PeerConnection? expectedPeer,
      }) async {
    final peer = _peers[peerId];

    if (peer == null) {
      return;
    }

    if (expectedPeer != null) {
      if (!identical(peer, expectedPeer)) {
        return;
      }
    }

    _peers.remove(peerId);
    //_peerIdToUserId.remove(peerId);

    try {
      await peer.close(sendBye: sendBye);
    } catch (e, stack) {
      debugPrint('[P2P][$peerId] Failed to close peer: $e\n$stack');
    }

    if (!_stateChanges.isClosed) {
      _stateChanges.add(
        P2PConnectionState(
          peerId: peerId,
          isOpen: false,
        ),
      );
    }
  }

  void _cleanupPendingSignals() {
    if (_disposed) {
      return;
    }

    final now = DateTime.now();

    final peerIds = List<String>.from(_pendingSignals.keys);

    for (final peerId in peerIds) {
      final signals = _pendingSignals[peerId];

      if (signals == null) {
        continue;
      }

      signals.removeWhere(
            (item) {
          return now.difference(item.createdAt) > pendingSignalTtl;
        },
      );

      if (signals.isEmpty) {
        _pendingSignals.remove(peerId);
      }
    }
  }

  Future<void> dispose() async {
    if (_disposed) {
      return;
    }

    _disposed = true;

    _cleanupTimer?.cancel();
    _cleanupTimer = null;

    await _signalingSubscription?.cancel();
    _signalingSubscription = null;

    final peers = List<PeerConnection>.from(_peers.values);

    _peers.clear();

    for (final peer in peers) {
      try {
        await peer.close(sendBye: true);
      } catch (e, stack) {
        debugPrint('[P2P] Failed to dispose peer: $e\n$stack');
      }
    }

    for (final t in _disconnectTimers.values) {
      t.cancel();
    }
    _disconnectTimers.clear();

    _pendingConnections.clear();
    _pendingSignals.clear();
    _peerIdToUserId.clear();

    if (!_incoming.isClosed) {
      await _incoming.close();
    }

    if (!_stateChanges.isClosed) {
      await _stateChanges.close();
    }

    if (!_incomingOffers.isClosed) {
      await _incomingOffers.close();
    }
  }

  void _ensureNotDisposed() {
    if (_disposed) {
      throw StateError('PeerConnectionPool is already disposed');
    }
  }
}

class _PendingSignal {
  const _PendingSignal({
    required this.message,
    required this.createdAt,
  });

  final SignalMessage message;
  final DateTime createdAt;
}