// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dht_user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DhtUserProfile _$DhtUserProfileFromJson(Map<String, dynamic> json) =>
    _DhtUserProfile(
      userId: json['userId'] as String,
      displayName: json['displayName'] as String?,
      masterPublicKey: json['masterPublicKey'] as String,
      devices: (json['devices'] as List<dynamic>)
          .map((e) => DhtDevice.fromJson(e as Map<String, dynamic>))
          .toList(),
      signature: json['signature'] as String,
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      sequence: (json['sequence'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$DhtUserProfileToJson(_DhtUserProfile instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'displayName': instance.displayName,
      'masterPublicKey': instance.masterPublicKey,
      'devices': instance.devices,
      'signature': instance.signature,
      'updatedAt': instance.updatedAt.toIso8601String(),
      'sequence': instance.sequence,
    };
