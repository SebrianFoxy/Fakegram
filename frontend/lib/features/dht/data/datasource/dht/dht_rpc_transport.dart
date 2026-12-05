import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../../../../webrtc/domain/repositories/webrtc_repository.dart';
import 'dht_network.dart';
import 'dht_udp_client.dart';

class DhtRpcTransport {
  DhtRpcTransport({
    required this.webrtc,
    required this.udpClient,
    required this.bootstrapPeerId,
    required this.getMyPeerId,
  });

  final WebrtcRepository webrtc;
  final DhtUdpClient udpClient;
  final String bootstrapPeerId;
  final Future<String> Function() getMyPeerId;

  final Map<String, Completer<Map<String, dynamic>>> _pending = {};

  Future<Map<String, dynamic>> send(
      String targetPeerId,
      Map<String, dynamic> rpc,) async {
    if (targetPeerId == bootstrapPeerId) {
      return udpClient.sendRpc(
        rpcType: rpc['type'] as String,
        rpcData: rpc,
      );
    }

    final id = 'dht_${DateTime.now().microsecondsSinceEpoch}_${rpc.hashCode}';
    final completer = Completer<Map<String, dynamic>>();
    _pending[id] = completer;

    try {
      if (!webrtc.isConnected(targetPeerId)) {
        await webrtc.connect(targetPeerId, targetPeerId);
      }

      final payload = utf8.encoder.convert(jsonEncode({
        'type': 'dht_rpc',
        'id': id,
        'rpc': rpc,
      }));
      await webrtc.send(targetPeerId, payload);

      return await completer.future.timeout(const Duration(seconds: 5));
    } catch (e) {
      _pending.remove(id);
      rethrow;
    }
  }

  void handleResponse(String id, Map<String, dynamic> response) {
    _pending.remove(id)?.complete(response);
  }

  Future<void> handleIncoming(
      String senderPeerId,
      String rpcId,
      Map<String, dynamic> rpc,
      DhtNetwork network,
      ) async {
    final response = network.handleRpc(senderPeerId, rpc);
    final payload = utf8.encoder.convert(jsonEncode({
      'type': 'dht_response',
      'id': rpcId,
      'response': response,
    }));
    try {
      await webrtc.send(senderPeerId, payload);
    } catch (e) {
      debugPrint('[DHT] response send failed: $e');
    }
  }
}