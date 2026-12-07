import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../../domain/entities/dht_peer.dart';
import '../../domain/entities/dht_user_profile.dart';
import '../../domain/repositories/dht_repository.dart';
import '../../domain/services/dht_crypto_utils.dart';
import '../datasource/dht/dht_network.dart';
import '../datasource/dht/dht_rpc_transport.dart';
import '../datasource/dht/dht_udp_client.dart';

class DhtRepositoryImpl implements DhtRepository {
  DhtRepositoryImpl({
    required this.localPeerId,
    required DhtUdpClient udpClient,
    required String bootstrapPeerId,
  }) : _udpClient = udpClient {
    _network = DhtNetwork(localPeerId: localPeerId);
    _transport = DhtRpcTransport(
      udpClient: udpClient,
      bootstrapPeerId: bootstrapPeerId,
    );
    _network.setRpcTransport(_transport.send);
  }

  final String localPeerId;
  final DhtUdpClient _udpClient;

  late final DhtNetwork _network;
  late final DhtRpcTransport _transport;

  @override
  Future<void> start() async {
    await _network.start();
  }

  @override
  Future<void> stop() async {
    await _network.stop();
  }

  @override
  Future<void> bootstrap(List<DhtPeer> seeds) => _network.bootstrap(seeds);

  @override
  Future<DhtPeer?> findPeer(String targetId) => _network.findPeer(targetId);

  @override
  Future<DhtUserProfile?> findUserProfile(String userId) async {
    final value = await _network.get('user:$userId');
    if (value == null) return null;

    try {
      final json = jsonDecode(value) as Map<String, dynamic>;
      final profile = DhtUserProfile.fromJson(json);

      final isValid = await DhtCryptoUtils.verifyProfile(profile);
      if (!isValid) {
        debugPrint('[DHT] invalid signature for user $userId — dropping');
        return null;
      }
      return profile;
    } catch (e) {
      debugPrint('[DHT] profile parse error: $e');
      return null;
    }
  }

  @override
  Future<void> publishProfile(DhtUserProfile profile) async {
    await _network.put('user:${profile.userId}', jsonEncode(profile.toJson()));
  }

  @override
  Future<void> put(String key, String value) => _network.put(key, value);

  @override
  Future<String?> get(String key) => _network.get(key);

  @override
  int get peerCount => _network.peerCount;

  @override
  List<DhtPeer> get allPeers => _network.allPeers;
}