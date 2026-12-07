import 'package:freezed_annotation/freezed_annotation.dart';

part 'dht_device.freezed.dart';
part 'dht_device.g.dart';

@freezed
abstract class DhtDevice with _$DhtDevice {
  const factory DhtDevice({
    required String peerId,
    required String publicKey,
    String? address,
    required DateTime lastSeen,
    @Default(true) bool isActive,
  }) = _DhtDevice;

  factory DhtDevice.fromJson(Map<String, dynamic> json) =>
      _$DhtDeviceFromJson(json);
}