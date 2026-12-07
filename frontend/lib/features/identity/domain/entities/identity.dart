import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'identity.freezed.dart';

@freezed
abstract class MasterKey with _$MasterKey {
  const factory MasterKey({
    required Uint8List publicKey,
    required Uint8List privateKey,
  }) = _MasterKey;
}

@freezed
abstract class DeviceKey with _$DeviceKey {
  const DeviceKey._();

  const factory DeviceKey({
    required Uint8List publicKey,
    required Uint8List privateKey,
  }) = _DeviceKey;

  String get peerId {
    final digest = sha1.convert(publicKey);
    return digest.bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }
}

@freezed
abstract class Identity with _$Identity {
  const Identity._();

  const factory Identity({
    required String userId,
    required MasterKey masterKey,
    required DeviceKey deviceKey,
  }) = _Identity;

  String get peerId => deviceKey.peerId;
}