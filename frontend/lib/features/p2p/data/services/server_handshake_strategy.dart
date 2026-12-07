import 'package:flutter/foundation.dart';
import '../../../webrtc/data/datasources/peer_connection_pool.dart';
import '../../../webrtc/data/datasources/signaling_datasource.dart';
import '../../domain/services/connection_strategy.dart';
import '../../domain/services/peer_id_resolver.dart';

class ServerHandshakeStrategy implements ConnectionStrategy {
  ServerHandshakeStrategy(this._resolver, this._pool, this._wsSignaling,);

  final PeerIdResolver _resolver;
  final PeerConnectionPool _pool;
  final SignalingDatasource _wsSignaling;

  @override
  String get name => 'server_handshake';

  @override
  Future<String> connect(String userId) async {
    final peerId = await _resolver.resolve(userId);

    if (!_pool.isConnected(peerId)) {
      debugPrint('[ServerHandshakeStrategy] connecting to $peerId');
      await _pool.connect(peerId, userId, signalingOverride: _wsSignaling);
    }

    return peerId;
  }
}