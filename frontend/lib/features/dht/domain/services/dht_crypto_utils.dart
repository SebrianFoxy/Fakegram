import 'dart:convert';
import 'dart:typed_data';
import 'package:cryptography/cryptography.dart';
import '../entities/dht_user_profile.dart';

class DhtCryptoUtils {
  static final _ed25519 = Ed25519();

  static Future<String> signProfile(
      DhtUserProfile profile,
      Uint8List masterPrivateKey) async {
    final canonical = canonicalJson(profile);
    final bytes = utf8.encode(canonical);

    final keyPair = await _ed25519.newKeyPairFromSeed(masterPrivateKey);
    final signature = await _ed25519.sign(bytes, keyPair: keyPair);

    return base64Encode(signature.bytes);
  }

  static Future<bool> verifyProfile(DhtUserProfile profile) async {
    if (profile.signature.isEmpty) return false;

    try {
      final canonical = canonicalJson(profile);
      final bytes = utf8.encode(canonical);

      final publicKey = SimplePublicKey(
        base64Decode(profile.masterPublicKey),
        type: KeyPairType.ed25519,
      );
      final signature = Signature(
        base64Decode(profile.signature),
        publicKey: publicKey,
      );

      return await _ed25519.verify(bytes, signature: signature);
    } catch (e) {
      return false;
    }
  }

  static String canonicalJson(DhtUserProfile profile) {
    final sortedDevices = [...profile.devices]
      ..sort((a, b) => a.peerId.compareTo(b.peerId));

    final map = <String, dynamic>{
      'userId': profile.userId,
      'displayName': profile.displayName,
      'masterPublicKey': profile.masterPublicKey,
      'devices': sortedDevices
          .map((d) => {
        'peerId': d.peerId,
        'publicKey': d.publicKey,
        'address': d.address,
        'isActive': d.isActive,
        'lastSeen': d.lastSeen.toUtc().toIso8601String(),
      })
          .toList(),
      'updatedAt': profile.updatedAt.toUtc().toIso8601String(),
      'sequence': profile.sequence,
    };

    return jsonEncode(map);
  }
}