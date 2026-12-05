import 'dart:typed_data';
import '../../data/datasources/peer_connection_pool.dart';

abstract class WebrtcRepository {
  Stream<IncomingP2P> get incoming;
  Stream<P2PConnectionState> get stateChanges;
  Stream<String> get incomingOffers;

  Future<void> connect(String remotePeerId, String remoteUserId);
  Future<void> send(String peerId, Uint8List bytes);
  Future<void> disconnect(String peerId);
  Future<void> resetAllConnections();
  Future<void> sendWithReconnect({
    required String remotePeerId,
    required String remoteUserId,
    required Uint8List bytes,
  });

  bool isConnected(String peerId);

  Future<String> requestHandshake(String remoteUserId);
}