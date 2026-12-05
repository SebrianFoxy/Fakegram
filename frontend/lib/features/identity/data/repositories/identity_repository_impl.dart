import 'dart:convert';
import 'dart:typed_data';
import 'package:bip39/bip39.dart' as bip39;
import 'package:cryptography/cryptography.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/identity.dart';
import '../../domain/repositories/identity_repository.dart';

class IdentityRepositoryImpl implements IdentityRepository {
  IdentityRepositoryImpl(this._secureStorage);

  final FlutterSecureStorage _secureStorage;

  static final _ed25519 = Ed25519();
  static final _hkdf = Hkdf(hmac: Hmac.sha256(), outputLength: 32);
  static const _currentUserIdKey = 'identity_current_user_id';

  @override
  Future<({Identity identity, String mnemonic})> createNewIdentity({
    String? userIdOverride,
  }) async {
    final mnemonic = bip39.generateMnemonic(strength: 256);
    final userId = userIdOverride ?? const Uuid().v4();

    final identity = await _buildIdentity(
      mnemonic: mnemonic,
      userId: userId,
    );

    await _saveMnemonic(userId, mnemonic);
    await _saveDeviceKey(userId, identity.deviceKey);
    await _secureStorage.write(key: _currentUserIdKey, value: userId);

    return (identity: identity, mnemonic: mnemonic);
  }

  @override
  Future<Identity> restoreFromMnemonic({
    required String mnemonic,
    required String userId,
  }) async {
    if (!bip39.validateMnemonic(mnemonic)) {
      throw const FormatException('Invalid mnemonic');
    }

    final identity = await _buildIdentity(
      mnemonic: mnemonic,
      userId: userId,
    );

    await _saveMnemonic(userId, mnemonic);
    await _saveDeviceKey(userId, identity.deviceKey);
    await _secureStorage.write(key: _currentUserIdKey, value: userId);

    return identity;
  }

  @override
  Future<Identity?> loadCurrentIdentity() async {
    final userId = await _secureStorage.read(key: _currentUserIdKey);
    if (userId == null) return null;

    final mnemonic = await _secureStorage.read(key: _mnemonicKey(userId));
    final devicePrivB64 = await _secureStorage.read(key: _deviceKey(userId));
    if (mnemonic == null || devicePrivB64 == null) return null;

    final masterKey = await _deriveMasterKey(mnemonic);
    final deviceKey = await _buildDeviceKeyFromPrivate(
      base64Decode(devicePrivB64),
    );

    return Identity(
      userId: userId,
      masterKey: masterKey,
      deviceKey: deviceKey,
    );
  }

  @override
  Future<void> deleteIdentity(String userId) async {
    await _secureStorage.delete(key: _mnemonicKey(userId));
    await _secureStorage.delete(key: _deviceKey(userId));

    final current = await _secureStorage.read(key: _currentUserIdKey);
    if (current == userId) {
      await _secureStorage.delete(key: _currentUserIdKey);
    }
  }

  static String _mnemonicKey(String userId) => 'identity_mnemonic_$userId';
  static String _deviceKey(String userId) => 'identity_device_key_$userId';

  Future<Identity> _buildIdentity({
    required String mnemonic,
    required String userId,
  }) async {
    final masterKey = await _deriveMasterKey(mnemonic);
    final deviceKey = await _generateDeviceKey();

    return Identity(
      userId: userId,
      masterKey: masterKey,
      deviceKey: deviceKey,
    );
  }

  Future<MasterKey> _deriveMasterKey(String mnemonic) async {
    final seed = bip39.mnemonicToSeed(mnemonic);
    final derived = await _hkdf.deriveKey(
      secretKey: SecretKey(seed),
      info: utf8.encode('fakegram_master_key'),
    );
    final masterPriv = await derived.extractBytes();

    final keyPair = await _ed25519.newKeyPairFromSeed(masterPriv);
    final masterPub = await keyPair.extractPublicKey();

    return MasterKey(
      publicKey: Uint8List.fromList(masterPub.bytes),
      privateKey: Uint8List.fromList(masterPriv),
    );
  }

  Future<DeviceKey> _generateDeviceKey() async {
    final keyPair = await _ed25519.newKeyPair();
    final priv = await keyPair.extractPrivateKeyBytes();
    final pub = await keyPair.extractPublicKey();

    return DeviceKey(
      publicKey: Uint8List.fromList(pub.bytes),
      privateKey: Uint8List.fromList(priv),
    );
  }

  Future<DeviceKey> _buildDeviceKeyFromPrivate(Uint8List privateKey) async {
    final keyPair = await _ed25519.newKeyPairFromSeed(privateKey);
    final pub = await keyPair.extractPublicKey();

    return DeviceKey(
      publicKey: Uint8List.fromList(pub.bytes),
      privateKey: privateKey,
    );
  }

  Future<void> _saveMnemonic(String userId, String mnemonic) =>
      _secureStorage.write(key: _mnemonicKey(userId), value: mnemonic);

  Future<void> _saveDeviceKey(String userId, DeviceKey deviceKey) =>
      _secureStorage.write(
        key: _deviceKey(userId),
        value: base64Encode(deviceKey.privateKey),
      );
}