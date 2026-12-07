import 'dart:async';
import 'package:fakegram/features/webrtc/data/datasources/signaling_datasource.dart';
import 'package:flutter/foundation.dart';
import '../../../dht/data/datasource/dht/dht_udp_client.dart';
import '../models/signal_message.dart';

class UdpSignalingDatasource implements SignalingDatasource {
  UdpSignalingDatasource({required this.udpClient}) {
    _sub = udpClient.relayIncoming.listen(_onRelay);
  }

  final DhtUdpClient udpClient;
  final _incoming = StreamController<SignalMessage>.broadcast();
  StreamSubscription? _sub;
  bool _disposed = false;

  @override
  Stream<SignalMessage> get incoming => _incoming.stream;

  @override
  Future<void> send(SignalMessage message) async {
    if (_disposed) return;
    debugPrint('[UDP-Signaling] send: recipientId=${message.recipientId}, recipientPeerId=${message.recipientPeerId}');
    await udpClient.sendRelay(
      toPeerId: message.recipientPeerId,
      payload: message.toJson(),
    );
  }

  void _onRelay(Map<String, dynamic> relay) {
    if (_disposed) return;
    try {
      final payload = relay['payload'] as Map<String, dynamic>;
      final message = SignalMessage.fromJson(payload);
      debugPrint('[UDP-Signaling] received: recipientId=${message.recipientId}, recipientPeerId=${message.recipientPeerId}');
      _incoming.add(SignalMessage.fromJson(payload));
    } catch (e) {
      debugPrint('[UDP-Signaling] parse error: $e');
    }
  }

  @override
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    await _sub?.cancel();
    await _incoming.close();
  }
}