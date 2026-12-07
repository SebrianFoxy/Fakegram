import 'dart:async';
import 'dart:typed_data';
import 'package:fakegram/features/webrtc/data/datasources/signaling_datasource.dart';
import 'package:flutter/foundation.dart';
import '../models/signal_message.dart';
import 'peer_connection.dart';

class IncomingP2P {
  const IncomingP2P({required this.peerId, required this.data});
  final String peerId;
  final Uint8List data;
}

class P2PConnectionState {
  const P2PConnectionState({required this.peerId, required this.isOpen});
  final String peerId;
  final bool isOpen;
}

class PeerConnectionPool {
  PeerConnectionPool({
    required this.wsSignaling,
    required this.udpSignaling,
    required this.getMyPeerId,
    required this.getMyUserId,
    this.connectionTimeout = const Duration(seconds: 30),
    this.pendingSignalTtl = const Duration(seconds: 30),
  }) {
    _wsSub = wsSignaling.incoming.listen(_onWsSignal);
    _udpSub = udpSignaling.incoming.listen(_onUdpSignal);

    _cleanupTimer = Timer.periodic(
      const Duration(seconds: 10),
          (_) => _cleanupPendingSignals(),
    );
  }

  final SignalingDatasource wsSignaling;
  final SignalingDatasource udpSignaling;

  final Future<String> Function() getMyPeerId;
  final Future<String> Function() getMyUserId;

  final Duration connectionTimeout;
  final Duration pendingSignalTtl;

  final Map<String, PeerConnection> _peers = <String, PeerConnection>{};
  final Map<String, Future<void>> _pendingConnections = <String, Future<void>>{};
  final Map<String, List<_PendingSignal>> _pendingSignals = <String, List<_PendingSignal>>{};
  final Map<String, Timer> _disconnectTimers = <String, Timer>{};
  final Map<String, String> _peerIdToUserId = <String, String>{};

  final StreamController<IncomingP2P> _incoming = StreamController<IncomingP2P>.broadcast();
  final StreamController<P2PConnectionState> _stateChanges = StreamController<P2PConnectionState>.broadcast();
  final StreamController<String> _incomingOffers = StreamController<String>.broadcast();

  StreamSubscription<SignalMessage>? _wsSub;
  StreamSubscription<SignalMessage>? _udpSub;
  Timer? _cleanupTimer;
  bool _disposed = false;

  Stream<IncomingP2P> get incoming => _incoming.stream;
  Stream<P2PConnectionState> get stateChanges => _stateChanges.stream;
  Stream<String> get incomingOffers => _incomingOffers.stream;

  List<String> get connectedPeers => _peers.entries
      .where((e) => e.value.isOpen)
      .map((e) => e.key)
      .toList(growable: false);

  bool hasConnection(String peerId) => _peers.containsKey(peerId);

  bool isConnected(String peerId) {
    final peer = _peers[peerId];
    if (peer == null) return false;
    return peer.isOpen;
  }

  bool hasAnyOpen() {
    for (final peer in _peers.values) {
      if (peer.isOpen) return true;
    }
    return false;
  }

  Future<void> _onWsSignal(SignalMessage message) async {
    if (_disposed) return;

    final myUserId = await getMyUserId();
    if (message.recipientId != myUserId) return;
    if (message.senderId == myUserId) return;

    final remotePeerId = message.senderPeerId;
    final remoteUserId = message.senderId;

    debugPrint('[P2P][WS][$remotePeerId] signal=${message.kind}');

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
            signaling: wsSignaling,
          );
        case SignalKind.answer:
          await _handleIncomingAnswer(
            remotePeerId,
            message,
            signaling: wsSignaling,
          );
        case SignalKind.ice:
          await _handleIncomingIce(
            remotePeerId,
            message,
            signaling: wsSignaling,
          );
        case SignalKind.bye:
          await _handleIncomingBye(remotePeerId);
      }
    } catch (e, stack) {
      debugPrint('[P2P][WS][$remotePeerId] Failed: $e\n$stack');
    }
  }

  Future<void> _handleHandshakeRequest(
      String remoteUserId,
      String remotePeerId,
      ) async {
    final myPeerId = await getMyPeerId();
    final myUserId = await getMyUserId();

    await wsSignaling.send(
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

  Future<void> _onUdpSignal(SignalMessage message) async {
    if (_disposed) return;

    final myUserId = await getMyUserId();
    if (message.recipientId != myUserId) return;
    if (message.senderId == myUserId) return;

    final remotePeerId = message.senderPeerId;
    final remoteUserId = message.senderId;

    debugPrint('[P2P][UDP][$remotePeerId] signal=${message.kind}');

    try {
      switch (message.kind) {
        case SignalKind.handshakeRequest:
        case SignalKind.handshakeResponse:
          return;
        case SignalKind.offer:
          await _handleIncomingOffer(
            remotePeerId,
            remoteUserId,
            message,
            signaling: udpSignaling,
          );
        case SignalKind.answer:
          await _handleIncomingAnswer(
            remotePeerId,
            message,
            signaling: udpSignaling,
          );
        case SignalKind.ice:
          await _handleIncomingIce(
            remotePeerId,
            message,
            signaling: udpSignaling,
          );
        case SignalKind.bye:
          await _handleIncomingBye(remotePeerId);
      }
    } catch (e, stack) {
      debugPrint('[P2P][UDP][$remotePeerId] Failed: $e\n$stack');
    }
  }

  Future<void> connect(
      String remotePeerId,
      String remoteUserId, {
        SignalingDatasource? signalingOverride,
      }) async {
    _ensureNotDisposed();

    final myPeerId = await getMyPeerId();
    if (remotePeerId == myPeerId) {
      throw ArgumentError('Cannot connect to yourself');
    }

    final existing = _peers[remotePeerId];
    if (existing != null && existing.isOpen) return;

    final existingPending = _pendingConnections[remotePeerId];
    if (existingPending != null) return existingPending;

    final signaling = signalingOverride ?? udpSignaling;

    final future = _connectInternal(remotePeerId, remoteUserId, signaling);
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
      SignalingDatasource signaling,
      ) async {
    final existing = _peers[remotePeerId];
    if (existing != null) {
      if (existing.isOpen) return;
      await _removePeer(remotePeerId, sendBye: false);
    }

    final peer = await _createPeer(remotePeerId, remoteUserId, signaling);
    await peer.call();

    if (peer.isOpen) return;

    try {
      await peer.statusChanges
          .firstWhere((s) =>
      s == PeerConnectionStatus.connected ||
          s == PeerConnectionStatus.failed ||
          s == PeerConnectionStatus.closed)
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
    if (isConnected(remotePeerId)) return;
    await connect(remotePeerId, remoteUserId);
  }

  Future<void> send(String peerId, Uint8List bytes) async {
    _ensureNotDisposed();
    debugPrint('🚨 POOL SEND peer=$peerId bytes=${bytes.length}');

    var peer = _peers[peerId];
    if (peer == null || !peer.isOpen) {
      final userId = _peerIdToUserId[peerId];
      if (userId == null) throw StateError('No P2P connection to $peerId');

      await connect(peerId, userId);
      peer = _peers[peerId];
    }

    if (peer == null || !peer.isOpen) {
      throw StateError('P2P connection to $peerId is not open');
    }

    try {
      await peer.send(bytes);
    } catch (e) {
      debugPrint('[POOL][$peerId] send failed, reconnect: $e');
      await _removePeer(peerId, sendBye: false);

      final userId = _peerIdToUserId[peerId];
      if (userId == null) rethrow;

      await connect(peerId, userId);
      final retryPeer = _peers[peerId];
      if (retryPeer == null || !retryPeer.isOpen) rethrow;
      await retryPeer.send(bytes);
    }
  }

  Future<void> disconnect(String peerId) => _removePeer(peerId, sendBye: true);

  Future<void> resetAllConnections() async {
    if (_disposed) return;
    debugPrint('[POOL] Resetting all connections...');

    for (final id in List<String>.from(_peers.keys)) {
      final peer = _peers[id];
      if (peer != null) {
        try {
          await peer.forceClose(reason: 'lifecycle_resumed');
        } catch (e) {
          debugPrint('[POOL][$id] forceClose failed: $e');
        }
      }
      await _removePeer(id, sendBye: false);
    }
  }

  Future<PeerConnection> _createPeer(
      String remotePeerId,
      String remoteUserId,
      SignalingDatasource signaling,
      ) async {
    debugPrint(
      '[POOL] _createPeer: remotePeerId=$remotePeerId, '
          'remoteUserId=$remoteUserId, signaling=${signaling.runtimeType}',
    );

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
        if (_disposed || _incoming.isClosed) return;
        _incoming.add(IncomingP2P(peerId: remotePeerId, data: bytes));
      },
      onError: (e, s) {
        debugPrint('[P2P][$remotePeerId] message stream error: $e\n$s');
      },
    );

    peer.statusChanges.listen(
          (status) {
        if (_disposed) return;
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
              if (_disposed) return;
              if (_peers[remotePeerId] != peer) return;
              if (peer.status != PeerConnectionStatus.disconnected) return;
              unawaited(_removePeer(remotePeerId, sendBye: false, expectedPeer: peer));
            },
          );
          return;
        }

        if (status == PeerConnectionStatus.failed ||
            status == PeerConnectionStatus.closed) {
          _disconnectTimers.remove(remotePeerId)?.cancel();
          if (_peers[remotePeerId] == peer) {
            unawaited(_removePeer(remotePeerId, sendBye: false, expectedPeer: peer));
          }
        }
      },
      onError: (e, s) {
        debugPrint('[P2P][$remotePeerId] status stream error: $e\n$s');
      },
    );

    peer.connectionChanges.listen(
          (isOpen) {
        if (_disposed || _stateChanges.isClosed) return;
        _stateChanges.add(P2PConnectionState(peerId: remotePeerId, isOpen: isOpen));
      },
      onError: (e, s) {
        debugPrint('[P2P][$remotePeerId] connection stream error: $e\n$s');
      },
    );

    await _replayPendingSignals(remotePeerId, peer);
    return peer;
  }

  Future<void> _handleIncomingOffer(
      String remotePeerId,
      String remoteUserId,
      SignalMessage message, {
        required SignalingDatasource signaling,
      }) async {
    final existing = _peers[remotePeerId];
    if (existing != null) {
      await _removePeer(remotePeerId, sendBye: false, expectedPeer: existing);
    }

    final peer = await _createPeer(remotePeerId, remoteUserId, signaling);
    await peer.handleSignal(message);
    await _replayPendingSignals(remotePeerId, peer);

    if (!_incomingOffers.isClosed) {
      _incomingOffers.add(remotePeerId);
    }
  }

  Future<void> _handleIncomingAnswer(
      String peerId,
      SignalMessage message, {
        required SignalingDatasource signaling,
      }) async {
    final peer = _peers[peerId];
    if (peer == null) {
      _queueSignal(peerId, message);
      return;
    }
    await peer.handleSignal(message);
  }

  Future<void> _handleIncomingIce(
      String peerId,
      SignalMessage message, {
        required SignalingDatasource signaling,
      }) async {
    final peer = _peers[peerId];
    if (peer == null) {
      _queueSignal(peerId, message);
      return;
    }
    await peer.handleSignal(message);
  }

  Future<void> _handleIncomingBye(String peerId) async {
    await _removePeer(peerId, sendBye: false);
  }

  void _queueSignal(String peerId, SignalMessage message) {
    _pendingSignals
        .putIfAbsent(peerId, () => [])
        .add(_PendingSignal(message: message, createdAt: DateTime.now()));
  }

  Future<void> _replayPendingSignals(String peerId, PeerConnection peer) async {
    final pending = _pendingSignals.remove(peerId);
    if (pending == null) return;

    for (final item in pending) {
      if (_disposed || _peers[peerId] != peer) return;
      try {
        await peer.handleSignal(item.message);
      } catch (e) {
        debugPrint('[P2P][$peerId] replay error: $e');
      }
    }
  }

  Future<void> _removePeer(
      String peerId, {
        required bool sendBye,
        PeerConnection? expectedPeer,
      }) async {
    final peer = _peers[peerId];
    if (peer == null) return;
    if (expectedPeer != null && !identical(peer, expectedPeer)) return;

    _peers.remove(peerId);

    try {
      await peer.close(sendBye: sendBye);
    } catch (e) {
      debugPrint('[P2P][$peerId] close error: $e');
    }

    if (!_stateChanges.isClosed) {
      _stateChanges.add(P2PConnectionState(peerId: peerId, isOpen: false));
    }
  }

  void _cleanupPendingSignals() {
    if (_disposed) return;
    final now = DateTime.now();

    for (final id in List<String>.from(_pendingSignals.keys)) {
      final list = _pendingSignals[id];
      if (list == null) continue;
      list.removeWhere((i) => now.difference(i.createdAt) > pendingSignalTtl);
      if (list.isEmpty) _pendingSignals.remove(id);
    }
  }

  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;

    _cleanupTimer?.cancel();
    _cleanupTimer = null;

    await _wsSub?.cancel();
    _wsSub = null;
    await _udpSub?.cancel();
    _udpSub = null;

    for (final peer in List<PeerConnection>.from(_peers.values)) {
      try {
        await peer.close(sendBye: true);
      } catch (e) {
        debugPrint('[P2P] dispose peer error: $e');
      }
    }
    _peers.clear();

    for (final t in _disconnectTimers.values) {
      t.cancel();
    }
    _disconnectTimers.clear();

    _pendingConnections.clear();
    _pendingSignals.clear();
    _peerIdToUserId.clear();

    if (!_incoming.isClosed) await _incoming.close();
    if (!_stateChanges.isClosed) await _stateChanges.close();
    if (!_incomingOffers.isClosed) await _incomingOffers.close();
  }

  void _ensureNotDisposed() {
    if (_disposed) throw StateError('PeerConnectionPool is already disposed');
  }
}

class _PendingSignal {
  const _PendingSignal({required this.message, required this.createdAt});
  final SignalMessage message;
  final DateTime createdAt;
}