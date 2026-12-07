// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dht_device.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DhtDevice _$DhtDeviceFromJson(Map<String, dynamic> json) => _DhtDevice(
      peerId: json['peerId'] as String,
      publicKey: json['publicKey'] as String,
      address: json['address'] as String?,
      lastSeen: DateTime.parse(json['lastSeen'] as String),
      isActive: json['isActive'] as bool? ?? true,
    );

Map<String, dynamic> _$DhtDeviceToJson(_DhtDevice instance) =>
    <String, dynamic>{
      'peerId': instance.peerId,
      'publicKey': instance.publicKey,
      'address': instance.address,
      'lastSeen': instance.lastSeen.toIso8601String(),
      'isActive': instance.isActive,
    };
