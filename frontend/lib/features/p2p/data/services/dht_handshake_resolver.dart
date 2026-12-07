import 'package:flutter/foundation.dart';
import '../../../dht/domain/repositories/dht_repository.dart';
import '../../domain/services/peer_id_resolver.dart';

class DhtResolver implements PeerIdResolver {
  DhtResolver(this._getDht, this._getMyPeerId);

  final Future<DhtRepository> Function(String myPeerId) _getDht;
  final Future<String> Function() _getMyPeerId;

  @override
  Future<String> resolve(String userId) async {
    final myPeerId = await _getMyPeerId();
    final dht = await _getDht(myPeerId);
    debugPrint('[DHTResolver] userID: $userId, peerID: $myPeerId');

    final profile = await dht.findUserProfile(userId);
    if (profile == null || profile.devices.isEmpty) {
      throw StateError('User $userId not found in DHT');
    }

    final active = profile.devices.firstWhere(
          (d) => d.isActive,
      orElse: () => profile.devices.first,
    );

    debugPrint('[DhtResolver] resolved $userId -> ${active.peerId}');
    return active.peerId;
  }
}