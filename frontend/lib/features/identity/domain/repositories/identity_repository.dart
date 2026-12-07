import '../entities/identity.dart';

abstract interface class IdentityRepository {
  Future<({Identity identity, String mnemonic})> createNewIdentity({
    String? userIdOverride,
  });

  Future<Identity> restoreFromMnemonic({
    required String mnemonic,
    required String userId,
  });

  Future<Identity?> loadIdentityForUser(String userId);

  Future<void> deleteIdentity(String userId);
}