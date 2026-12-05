import 'dart:typed_data';
import 'package:fakegram/features/p2p/data/services/p2p_connection_manager.dart';
import 'package:flutter/foundation.dart';
import '../../domain/repositories/webrtc_repository.dart';
import '../datasources/peer_connection_pool.dart';

class WebrtcRepositoryImpl implements WebrtcRepository {
  WebrtcRepositoryImpl(this._pool, this._p2pManager);
  final PeerConnectionPool _pool;
  final P2PConnectionManager _p2pManager;

  @override
  Stream<IncomingP2P> get incoming => _pool.incoming;

  @override
  Stream<String> get incomingOffers => _pool.incomingOffers;

  @override
  Stream<P2PConnectionState> get stateChanges => _pool.stateChanges;

  @override
  Future<void> connect(String remotePeerId, String remoteUserId) {
    debugPrint(
        '[WebRTC repository] connect. '
            'RemotePeerID: $remotePeerId, remoteUserID: $remoteUserId'
    );
    return _pool.connect(remotePeerId, remoteUserId);
  }

  @override
  Future<void> send(String peerId, Uint8List bytes) {
    debugPrint('🚨 REPOSITORY SEND '
          'peer=$peerId '
          'bytes=${bytes.length}',);

    return _pool.send(
      peerId,
      bytes,
    );
  }

  @override
  Future<void> sendWithReconnect({
    required String remotePeerId,
    required String remoteUserId,
    required Uint8List bytes,
  }) async {
    if (isConnected(remotePeerId)) {
      try {
        await send(remotePeerId, bytes);
        return;
      } catch (e) {
        debugPrint('[P2P] send failed, will reconnect: $e');
      }
    }

    final freshPeerId = await _p2pManager.ensureConnected(remoteUserId);

    await send(freshPeerId, bytes);
  }

  @override
  Future<void> resetAllConnections() => _pool.resetAllConnections();

  @override
  Future<void> disconnect(String peerId) =>
      _pool.disconnect(peerId);

  @override
  bool isConnected(String peerId) =>
      _pool.isConnected(peerId);

  @override
  Future<String> requestHandshake(String remoteUserId) =>
      _pool.requestHandshake(remoteUserId);
}