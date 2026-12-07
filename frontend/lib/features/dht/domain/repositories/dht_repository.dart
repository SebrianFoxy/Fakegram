import '../../domain/entities/dht_peer.dart';
import '../entities/dht_user_profile.dart';

abstract interface class DhtRepository {
  Future<void> start();
  Future<void> stop();
  Future<void> bootstrap(List<DhtPeer> seeds);

  Future<DhtPeer?> findPeer(String targetId);

  Future<void> publishProfile(DhtUserProfile profile);
  Future<DhtUserProfile?> findUserProfile(String userId);

  Future<void> put(String key, String value);
  Future<String?> get(String key);

  int get peerCount;

  List<DhtPeer> get allPeers;
}