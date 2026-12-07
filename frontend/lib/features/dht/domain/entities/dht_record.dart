import 'package:freezed_annotation/freezed_annotation.dart';

part 'dht_record.freezed.dart';
part 'dht_record.g.dart';

@freezed
abstract class DhtRecord with _$DhtRecord {
  const factory DhtRecord({
    required String key,
    required String value,
    required String publisherId,
    required DateTime expiresAt,
    @Default(0) int sequence,
  }) = _DhtRecord;

  const DhtRecord._();

  bool get isExpired => DateTime.now().isAfter(expiresAt);

  factory DhtRecord.fromJson(Map<String, dynamic> json) =>
      _$DhtRecordFromJson(json);
}