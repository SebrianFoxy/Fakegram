import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../../../webrtc/domain/repositories/webrtc_repository.dart';
import '../../domain/entities/dht_peer.dart';
import '../../domain/entities/dht_user_profile.dart';
import '../../domain/repositories/dht_repository.dart';
import '../../domain/services/dht_crypto_utils.dart';
import '../datasource/dht/dht_network.dart';
import '../datasource/dht/dht_rpc_transport.dart';
import '../datasource/dht/dht_udp_client.dart';

class DhtRepositoryImpl implements DhtRepository {
  DhtRepositoryImpl({
    required this.webrtc,
    required this.localPeerId,
    required DhtUdpClient udpClient,
    required String bootstrapPeerId,
  }) : _udpClient = udpClient {
    _network = DhtNetwork(localPeerId: localPeerId);
    _transport = DhtRpcTransport(
      webrtc: webrtc,
      udpClient: udpClient,
      bootstrapPeerId: bootstrapPeerId,
      getMyPeerId: () async => localPeerId,
    );
    _network.setRpcTransport(_transport.send);
  }

  final WebrtcRepository webrtc;
  final String localPeerId;
  final DhtUdpClient _udpClient;

  late final DhtNetwork _network;
  late final DhtRpcTransport _transport;
  StreamSubscription? _incomingSub;

  void _onIncoming(packet) {
    try {
      final map = jsonDecode(utf8.decode(packet.data)) as Map<String, dynamic>;
      final type = map['type'] as String?;

      if (type == 'dht_rpc') {
        final rpcId = map['id'] as String?;
        final rpc = map['rpc'] as Map<String, dynamic>?;
        if (rpcId != null && rpc != null) {
          _transport.handleIncoming(packet.peerId, rpcId, rpc, _network);
        }
      } else if (type == 'dht_response') {
        final id = map['id'] as String?;
        final response = map['response'] as Map<String, dynamic>?;
        if (id != null && response != null) {
          _transport.handleResponse(id, response);
        }
      }
    } catch (e) {
      debugPrint('[DHT] parse error: $e');
    }
  }

  @override
  Future<void> start() async {
    if (_incomingSub != null) return;
    await _network.start();
    await _udpClient.start(myPeerId: localPeerId);
    _incomingSub = webrtc.incoming.listen(_onIncoming);
  }

  @override
  Future<void> stop() async {
    await _incomingSub?.cancel();
    _incomingSub = null;
    await _network.stop();
    await _udpClient.dispose();
  }

  @override
  Future<void> bootstrap(List<DhtPeer> seeds) => _network.bootstrap(seeds);

  @override
  Future<DhtPeer?> findPeer(String targetId) => _network.findPeer(targetId);

  @override
  Future<DhtUserProfile?> findUserProfile(String userId) async {
    debugPrint('[DHT findUserProfile] userID: $userId');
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