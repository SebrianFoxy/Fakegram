import 'package:flutter/foundation.dart';
import '../../../webrtc/data/datasources/peer_connection_pool.dart';
import '../../../webrtc/data/datasources/signaling_datasource.dart';
import '../../domain/services/connection_strategy.dart';
import '../../domain/services/peer_id_resolver.dart';

class DhtStrategy implements ConnectionStrategy {
  DhtStrategy(this._resolver, this._pool, this.udpSignaling);

  final PeerIdResolver _resolver;
  final PeerConnectionPool _pool;
  final SignalingDatasource udpSignaling;

  @override
  String get name => 'dht';

  @override
  Future<String> connect(String userId) async {
    debugPrint('[DhtStrategy] connect by $userId');
    final peerId = await _resolver.resolve(userId);

    if (!_pool.isConnected(peerId)) {
      debugPrint('[DhtStrategy] connecting to $peerId');
      await _pool.connect(peerId, userId, signalingOverride: udpSignaling);
    }

    return peerId;
  }
}