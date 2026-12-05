import 'package:freezed_annotation/freezed_annotation.dart';

part 'dht_peer.freezed.dart';
part 'dht_peer.g.dart';

@freezed
abstract class DhtPeer with _$DhtPeer {
  const factory DhtPeer({
    required String peerId,
    String? userId,
    String? displayName,
    String? publicKey,
    String? address,
    DateTime? lastSeen,
  }) = _DhtPeer;

  factory DhtPeer.fromJson(Map<String, dynamic> json) =>
      _$DhtPeerFromJson(json);
}