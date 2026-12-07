// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dht_peer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DhtPeer _$DhtPeerFromJson(Map<String, dynamic> json) => _DhtPeer(
      peerId: json['peerId'] as String,
      userId: json['userId'] as String?,
      displayName: json['displayName'] as String?,
      publicKey: json['publicKey'] as String?,
      address: json['address'] as String?,
      lastSeen: json['lastSeen'] == null
          ? null
          : DateTime.parse(json['lastSeen'] as String),
    );

Map<String, dynamic> _$DhtPeerToJson(_DhtPeer instance) => <String, dynamic>{
      'peerId': instance.peerId,
      'userId': instance.userId,
      'displayName': instance.displayName,
      'publicKey': instance.publicKey,
      'address': instance.address,
      'lastSeen': instance.lastSeen?.toIso8601String(),
    };
