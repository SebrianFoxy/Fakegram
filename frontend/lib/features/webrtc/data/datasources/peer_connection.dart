import 'dart:async';
import 'dart:typed_data';
import 'package:fakegram/features/webrtc/data/datasources/signaling_datasource.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import '../models/signal_message.dart';

enum PeerConnectionStatus {
  newConnection,
  connecting,
  connected,
  disconnected,
  failed,
  closed,
}

class PeerConnection {
  PeerConnection({
    required this.remotePeerId,
    required this.remoteUserId,
    required this.myPeerId,
    required this.myUserId,
    required this.signaling,
    this.connectionTimeout = const Duration(seconds: 30),
  }) {
    _initialization = _init();
  }

  final String remotePeerId;
  final String remoteUserId;
  final String myPeerId;
  final String myUserId;
  final SignalingDatasource signaling;
  final Duration connectionTimeout;

  late RTCPeerConnection _pc;

  RTCDataChannel? _channel;

  final StreamController<Uint8List> _messages =
  StreamController<Uint8List>.broadcast();

  final StreamController<bool> _connectionChanges =
  StreamController<bool>.broadcast();

  final StreamController<PeerConnectionStatus> _statusChanges =
  StreamController<PeerConnectionStatus>.broadcast();

  final List<RTCIceCandidate> _pendingRemoteCandidates = <RTCIceCandidate>[];

  Future<void>? _initialization;

  Timer? _connectionTimer;

  bool _disposed = false;
  bool _remoteDescriptionSet = false;
  bool _isOpen = false;
  bool _localOfferCreated = false;
  bool _answerCreated = false;

  PeerConnectionStatus _status = PeerConnectionStatus.newConnection;

  Stream<Uint8List> get messages => _messages.stream;

  Stream<bool> get connectionChanges => _connectionChanges.stream;

  Stream<PeerConnectionStatus> get statusChanges => _statusChanges.stream;

  PeerConnectionStatus get status => _status;

  bool get isOpen => _isOpen;

  bool get isClosed => _status == PeerConnectionStatus.closed;

  Future<void> get initialized => _initialization ?? Future.value();

  Future<void> _init() async {
    if (_disposed) {
      return;
    }

    _setStatus(PeerConnectionStatus.connecting);

    final configuration = <String, dynamic>{
      'iceServers': [
        {
          'urls': [
            'stun:stun.l.google.com:19302',
            'stun:stun1.l.google.com:19302',
          ],
        },
      ],
      'sdpSemantics': 'unified-plan',
    };

    _pc = await createPeerConnection(configuration);

    _pc.onIceCandidate = _onIceCandidate;
    _pc.onConnectionState = _onConnectionState;
    _pc.onIceConnectionState = _onIceConnectionState;
    _pc.onSignalingState = _onSignalingState;
    _pc.onDataChannel = _onDataChannel;

    _startConnectionTimeout();

    debugPrint('[P2P][$remotePeerId] PeerConnection initialized');
  }

  void _startConnectionTimeout() {
    _connectionTimer?.cancel();

    _connectionTimer = Timer(connectionTimeout, () {
      if (_disposed) {
        return;
      }

      if (_isOpen) {
        return;
      }

      debugPrint('[P2P][$remotePeerId] connection timeout');

      _setStatus(PeerConnectionStatus.failed);
    });
  }

  void _cancelConnectionTimeout() {
    _connectionTimer?.cancel();
    _connectionTimer = null;
  }

  Future<void> call() async {
    debugPrint('[P2P][$remotePeerId] call: remoteUserId=$remoteUserId');
    await initialized;

    if (_disposed) {
      return;
    }

    if (_localOfferCreated) {
      debugPrint('[P2P][$remotePeerId] call: offer already created');
      return;
    }

    await _createChannel();

    final offer = await _pc.createOffer(<String, dynamic>{});

    await _pc.setLocalDescription(offer);

    _localOfferCreated = true;

    debugPrint('[P2P][$remotePeerId] call: local offer created');

    await signaling.send(
      SignalMessage(
        senderId: myUserId,
        recipientId: remoteUserId,
        senderPeerId: myPeerId,
        recipientPeerId: remotePeerId,
        kind: SignalKind.offer,
        data: <String, dynamic>{
          'sdp': offer.sdp,
          'type': offer.type,
        },
      ),
    );
  }

  Future<void> handleSignal(SignalMessage message) async {
    await initialized;

    if (_disposed) {
      return;
    }

    switch (message.kind) {
      case SignalKind.offer:
        await _handleOffer(message);

      case SignalKind.answer:
        await _handleAnswer(message);

      case SignalKind.ice:
        await _handleIce(message);

      case SignalKind.bye:
        await close(sendBye: false);

      case SignalKind.handshakeRequest:
      case SignalKind.handshakeResponse:
        debugPrint('[P2P][$remotePeerId] Unexpected handshake in PeerConnection');
    }
  }

  Future<void> _handleOffer(SignalMessage message) async {
    debugPrint('[P2P][$remotePeerId] _handleOffer called');
    if (_disposed) {
      return;
    }

    final sdp = message.data['sdp'] as String?;
    final type = message.data['type'] as String?;

    if (sdp == null) {
      throw StateError('Invalid offer from $remotePeerId');
    }

    if (type == null) {
      throw StateError('Invalid offer from $remotePeerId');
    }

    final currentDescription = await _pc.getRemoteDescription();

    if (currentDescription != null) {
      debugPrint('[P2P][$remotePeerId] Remote description already exists');
      return;
    }

    final offer = RTCSessionDescription(sdp, type);

    await _pc.setRemoteDescription(offer);

    _remoteDescriptionSet = true;

    await _flushPendingRemoteCandidates();

    await _createAnswer();
  }

  Future<void> _createAnswer() async {
    if (_disposed) {
      return;
    }

    if (_answerCreated) {
      return;
    }

    final answer = await _pc.createAnswer(<String, dynamic>{});

    await _pc.setLocalDescription(answer);

    _answerCreated = true;

    debugPrint('[P2P][$remotePeerId] answer created');

    await signaling.send(
      SignalMessage(
        senderId: myUserId,
        recipientId: remoteUserId,
        senderPeerId: myPeerId,
        recipientPeerId: remotePeerId,
        kind: SignalKind.answer,
        data: <String, dynamic>{
          'sdp': answer.sdp,
          'type': answer.type,
        },
      ),
    );
  }

  Future<void> _handleAnswer(SignalMessage message) async {
    if (_disposed) {
      return;
    }

    final sdp = message.data['sdp'] as String?;
    final type = message.data['type'] as String?;

    if (sdp == null) {
      throw StateError('Invalid answer from $remotePeerId');
    }

    if (type == null) {
      throw StateError('Invalid answer from $remotePeerId');
    }

    final currentDescription = await _pc.getRemoteDescription();

    if (currentDescription != null) {
      debugPrint('[P2P][$remotePeerId] Remote description already exists');
      return;
    }

    final answer = RTCSessionDescription(sdp, type);

    await _pc.setRemoteDescription(answer);

    _remoteDescriptionSet = true;

    await _flushPendingRemoteCandidates();

    debugPrint('[P2P][$remotePeerId] remote answer applied');
  }

  Future<void> _handleIce(SignalMessage message) async {
    if (_disposed) {
      return;
    }

    final candidateString = message.data['candidate'] as String?;

    final sdpMid = message.data['sdpMid'] as String?;

    final rawSdpMLineIndex = message.data['sdpMLineIndex'];

    int? sdpMLineIndex;

    if (rawSdpMLineIndex is int) {
      sdpMLineIndex = rawSdpMLineIndex;
    } else if (rawSdpMLineIndex is num) {
      sdpMLineIndex = rawSdpMLineIndex.toInt();
    }

    if (candidateString == null) {
      return;
    }

    if (candidateString.isEmpty) {
      return;
    }

    final candidate = RTCIceCandidate(
      candidateString,
      sdpMid,
      sdpMLineIndex,
    );

    if (!_remoteDescriptionSet) {
      _pendingRemoteCandidates.add(candidate);

      debugPrint(
        '[P2P][$remotePeerId] ICE queued. '
            'pending=${_pendingRemoteCandidates.length}',
      );

      return;
    }

    try {
      await _pc.addCandidate(candidate);
    } catch (e, stack) {
      debugPrint('[P2P][$remotePeerId] Failed to add ICE: $e\n$stack');
    }
  }

  Future<void> _flushPendingRemoteCandidates() async {
    if (!_remoteDescriptionSet) {
      return;
    }

    if (_pendingRemoteCandidates.isEmpty) {
      return;
    }

    final candidates = List<RTCIceCandidate>.from(_pendingRemoteCandidates);

    _pendingRemoteCandidates.clear();

    debugPrint(
      '[P2P][$remotePeerId] Flushing '
          '${candidates.length} queued ICE candidates',
    );

    for (final candidate in candidates) {
      if (_disposed) {
        return;
      }

      try {
        await _pc.addCandidate(candidate);
      } catch (e, stack) {
        debugPrint('[P2P][$remotePeerId] Failed to add queued ICE: $e\n$stack');
      }
    }
  }

  Future<void> _createChannel() async {
    if (_disposed) {
      return;
    }

    if (_channel != null) {
      return;
    }

    final channel = await _pc.createDataChannel('chat', RTCDataChannelInit());

    _bindChannel(channel);

    debugPrint('[P2P][$remotePeerId] DataChannel created: chat');
  }

  void _onDataChannel(RTCDataChannel channel) {
    if (_disposed) {
      return;
    }

    debugPrint('[P2P][$remotePeerId] Incoming data channel: ${channel.label}');

    if (_channel != null) {
      if (!identical(_channel, channel)) {
        final previousChannel = _channel;

        _channel = null;
        _isOpen = false;

        if (previousChannel != null) {
          unawaited(_closeChannel(previousChannel));
        }
      }
    }

    _bindChannel(channel);
  }

  void _bindChannel(RTCDataChannel channel) {
    if (_disposed) {
      return;
    }

    if (identical(_channel, channel)) {
      debugPrint('[P2P][$remotePeerId] Same DataChannel already bound');
      return;
    }

    _channel = channel;

    channel.onDataChannelState = _onDataChannelState;

    channel.onMessage = _onDataChannelMessage;

    debugPrint('[P2P][$remotePeerId] DataChannel bound: ${channel.label}');

    _updateOpenState();
  }

  Future<void> _closeChannel(RTCDataChannel channel) async {
    try {
      await channel.close();
    } catch (e) {
      debugPrint('[P2P][$remotePeerId] DataChannel close error: $e');
    }
  }

  void _onDataChannelState(RTCDataChannelState state) {
    if (_disposed) {
      return;
    }

    debugPrint('[P2P][$remotePeerId] dataChannelState=$state');

    _updateOpenState();
  }

  void _updateOpenState() {
    if (_disposed) {
      return;
    }

    final channel = _channel;

    final channelOpen = channel != null &&
        channel.state == RTCDataChannelState.RTCDataChannelOpen;

    if (channelOpen == _isOpen) {
      return;
    }

    _isOpen = channelOpen;

    debugPrint('[P2P][$remotePeerId] isOpen changed: $_isOpen');

    if (_isOpen) {
      _cancelConnectionTimeout();
      _setStatus(PeerConnectionStatus.connected);
    } else if (_status == PeerConnectionStatus.connected) {
      _setStatus(PeerConnectionStatus.disconnected);
    }

    if (!_connectionChanges.isClosed) {
      _connectionChanges.add(_isOpen);
    }
  }

  void _markDisconnected(String reason) {
    if (_disposed) {
      return;
    }

    debugPrint('[P2P][$remotePeerId] markDisconnected: $reason');

    if (_isOpen) {
      _isOpen = false;

      if (!_connectionChanges.isClosed) {
        _connectionChanges.add(false);
      }
    }

    if (_status != PeerConnectionStatus.disconnected) {
      _setStatus(PeerConnectionStatus.disconnected);
    }
  }

  void _markFailed(String reason) {
    if (_disposed) {
      return;
    }

    debugPrint('[P2P][$remotePeerId] markFailed: $reason');

    if (_isOpen) {
      _isOpen = false;

      if (!_connectionChanges.isClosed) {
        _connectionChanges.add(false);
      }
    }

    if (_status != PeerConnectionStatus.failed) {
      _setStatus(PeerConnectionStatus.failed);
    }
  }

  Future<void> forceClose({String reason = 'manual'}) async {
    debugPrint('[P2P][$remotePeerId] forceClose: $reason');
    await close(sendBye: false);
  }

  void _onDataChannelMessage(RTCDataChannelMessage message) {
    if (_disposed) {
      return;
    }

    final Uint8List bytes;

    if (message.isBinary) {
      bytes = Uint8List.fromList(message.binary);
    } else {
      bytes = Uint8List.fromList(message.text.codeUnits);
    }

    debugPrint('[P2P][$remotePeerId] received ${bytes.length} bytes');

    if (!_messages.isClosed) {
      _messages.add(bytes);
    }
  }

  Future<void> send(Uint8List bytes) async {
    await initialized;

    if (_disposed) {
      throw StateError('PeerConnection is disposed');
    }

    final channel = _channel;

    if (channel == null) {
      throw StateError('DataChannel is not created');
    }

    if (channel.state != RTCDataChannelState.RTCDataChannelOpen) {
      throw StateError('DataChannel is not open');
    }

    debugPrint('🚨 PEER SEND peer=$remotePeerId bytes=${bytes.length}');

    await channel.send(RTCDataChannelMessage.fromBinary(bytes));
  }

  void _onIceCandidate(RTCIceCandidate candidate) {
    if (_disposed) {
      return;
    }

    final candidateString = candidate.candidate;

    if (candidateString == null) {
      return;
    }

    if (candidateString.isEmpty) {
      return;
    }

    unawaited(
      signaling.send(
        SignalMessage(
          senderId: myUserId,
          recipientId: remoteUserId,
          senderPeerId: myPeerId,
          recipientPeerId: remotePeerId,
          kind: SignalKind.ice,
          data: <String, dynamic>{
            'candidate': candidateString,
            'sdpMid': candidate.sdpMid,
            'sdpMLineIndex': candidate.sdpMLineIndex,
          },
        ),
      ),
    );
  }

  void _onConnectionState(RTCPeerConnectionState state) {
    if (_disposed) {
      return;
    }

    debugPrint('[P2P][$remotePeerId] connectionState=$state');

    switch (state) {
      case RTCPeerConnectionState.RTCPeerConnectionStateNew:
        _setStatus(PeerConnectionStatus.newConnection);

      case RTCPeerConnectionState.RTCPeerConnectionStateConnecting:
        _setStatus(PeerConnectionStatus.connecting);

      case RTCPeerConnectionState.RTCPeerConnectionStateConnected:
        _updateOpenState();

      case RTCPeerConnectionState.RTCPeerConnectionStateDisconnected:
        _markDisconnected('connection_disconnected');

      case RTCPeerConnectionState.RTCPeerConnectionStateFailed:
        _markFailed('connection_failed');

      case RTCPeerConnectionState.RTCPeerConnectionStateClosed:
        _setStatus(PeerConnectionStatus.closed);
    }
  }

  void _onIceConnectionState(RTCIceConnectionState state) {
    if (_disposed) {
      return;
    }

    debugPrint('[P2P][$remotePeerId] iceConnectionState=$state');

    if (state == RTCIceConnectionState.RTCIceConnectionStateFailed) {
      _markFailed('ice_failed');
    }
  }

  void _onSignalingState(RTCSignalingState state) {
    if (_disposed) {
      return;
    }

    debugPrint('[P2P][$remotePeerId] signalingState=$state');
  }

  void _setStatus(PeerConnectionStatus next) {
    if (_status == next) {
      return;
    }

    _status = next;

    if (!_statusChanges.isClosed) {
      _statusChanges.add(next);
    }
  }

  Future<void> close({bool sendBye = true}) async {
    if (_disposed) {
      return;
    }

    _disposed = true;

    _cancelConnectionTimeout();

    if (sendBye) {
      try {
        await signaling.send(
          SignalMessage(
            senderId: myUserId,
            recipientId: remoteUserId,
            senderPeerId: myPeerId,
            recipientPeerId: remotePeerId,
            kind: SignalKind.bye,
            data: <String, dynamic>{},
          ),
        );
      } catch (e) {
        debugPrint('[P2P][$remotePeerId] Failed to send bye: $e');
      }
    }

    _isOpen = false;

    _setStatus(PeerConnectionStatus.closed);

    if (!_connectionChanges.isClosed) {
      _connectionChanges.add(false);
    }

    final channel = _channel;
    _channel = null;

    if (channel != null) {
      try {
        await channel.close();
      } catch (e) {
        debugPrint('[P2P][$remotePeerId] DataChannel close error: $e');
      }
    }

    try {
      await _pc.close();
    } catch (e) {
      debugPrint('[P2P][$remotePeerId] PeerConnection close error: $e');
    }

    _pendingRemoteCandidates.clear();

    if (!_messages.isClosed) {
      await _messages.close();
    }

    if (!_connectionChanges.isClosed) {
      await _connectionChanges.close();
    }

    if (!_statusChanges.isClosed) {
      await _statusChanges.close();
    }

    debugPrint('[P2P][$remotePeerId] PeerConnection closed');
  }
}