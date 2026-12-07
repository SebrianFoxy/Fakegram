import 'dart:async';
import 'package:flutter/foundation.dart';
import 'dht_network.dart';
import 'dht_udp_client.dart';

class DhtRpcTransport {
  DhtRpcTransport({
    required this.udpClient,
    required this.bootstrapPeerId,
  });

  final DhtUdpClient udpClient;
  final String bootstrapPeerId;

  Future<Map<String, dynamic>> send(
      String targetPeerId,
      Map<String, dynamic> rpc,
      ) async {
    return udpClient.sendRpc(
      rpcType: rpc['type'] as String,
      rpcData: rpc,
    );
  }

  void handleResponse(String id, Map<String, dynamic> response) {}

  Future<void> handleIncoming(
      String senderPeerId,
      String rpcId,
      Map<String, dynamic> rpc,
      DhtNetwork network,
      ) async {}
}