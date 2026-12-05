// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dht_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DhtRecord _$DhtRecordFromJson(Map<String, dynamic> json) => _DhtRecord(
      key: json['key'] as String,
      value: json['value'] as String,
      publisherId: json['publisherId'] as String,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      sequence: (json['sequence'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$DhtRecordToJson(_DhtRecord instance) =>
    <String, dynamic>{
      'key': instance.key,
      'value': instance.value,
      'publisherId': instance.publisherId,
      'expiresAt': instance.expiresAt.toIso8601String(),
      'sequence': instance.sequence,
    };
