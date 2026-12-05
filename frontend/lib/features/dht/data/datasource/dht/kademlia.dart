import 'dart:math';
import 'dart:typed_data';
import 'package:crypto/crypto.dart';

const int kIdBytes = 20;
const int kIdHexLength = kIdBytes * 2;

abstract final class Kademlia {
  Kademlia._();

  static String generateId() {
    final rng = Random.secure();
    final bytes = Uint8List.fromList(
      List<int>.generate(kIdBytes, (_) => rng.nextInt(256)),
    );
    return _bytesToHex(bytes);
  }

  static String idFromPublicKey(Uint8List publicKeyBytes) {
    final digest = sha1.convert(publicKeyBytes);
    return _bytesToHex(Uint8List.fromList(digest.bytes));
  }

  static String keyFromString(String value) {
    final digest = sha1.convert(value.codeUnits);
    return _bytesToHex(Uint8List.fromList(digest.bytes));
  }

  static BigInt distance(String idA, String idB) {
    final a = _hexToBytes(idA);
    final b = _hexToBytes(idB);
    final xored = Uint8List(kIdBytes);
    for (var i = 0; i < kIdBytes; i++) {
      xored[i] = a[i] ^ b[i];
    }
    return _bytesToBigInt(xored);
  }

  static int bucketIndex(String localId, String remoteId) {
    final a = _hexToBytes(localId);
    final b = _hexToBytes(remoteId);
    for (var bytePos = 0; bytePos < kIdBytes; bytePos++) {
      final xor = a[bytePos] ^ b[bytePos];
      if (xor != 0) {
        return (kIdBytes - bytePos - 1) * 8 + _highBit(xor);
      }
    }
    return 0;
  }

  static bool isValidId(String id) =>
      id.length == kIdHexLength &&
          RegExp(r'^[0-9a-f]{40}$', caseSensitive: false).hasMatch(id);

  static String _bytesToHex(Uint8List bytes) =>
      bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

  static Uint8List _hexToBytes(String hex) {
    final normalized = hex.toLowerCase().padLeft(kIdHexLength, '0');
    final bytes = Uint8List(kIdBytes);
    for (var i = 0; i < kIdBytes; i++) {
      bytes[i] = int.parse(normalized.substring(i * 2, i * 2 + 2), radix: 16);
    }
    return bytes;
  }

  static BigInt _bytesToBigInt(Uint8List bytes) {
    var result = BigInt.zero;
    for (final b in bytes) {
      result = (result << 8) | BigInt.from(b);
    }
    return result;
  }

  static int _highBit(int byte) {
    int pos = 7;
    while (pos >= 0 && (byte & (1 << pos)) == 0) {
      pos--;
    }
    return pos;
  }
}