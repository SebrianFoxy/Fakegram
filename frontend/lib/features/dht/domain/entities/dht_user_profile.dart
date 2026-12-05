import 'package:freezed_annotation/freezed_annotation.dart';
import 'dht_device.dart';

part 'dht_user_profile.freezed.dart';
part 'dht_user_profile.g.dart';

@freezed
abstract class DhtUserProfile with _$DhtUserProfile {
  const factory DhtUserProfile({
    required String userId,
    String? displayName,
    required String masterPublicKey,
    required List<DhtDevice> devices,
    required String signature,
    required DateTime updatedAt,
    @Default(0) int sequence,
  }) = _DhtUserProfile;

  factory DhtUserProfile.fromJson(Map<String, dynamic> json) =>
      _$DhtUserProfileFromJson(json);
}