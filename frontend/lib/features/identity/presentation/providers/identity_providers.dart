import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/service_locator.dart';
import '../../domain/entities/identity.dart';
import '../../domain/repositories/identity_repository.dart';
import '../../data/repositories/identity_repository_impl.dart';

part 'identity_providers.g.dart';

@Riverpod(keepAlive: true)
IdentityRepository identityRepository(Ref ref) {
  return IdentityRepositoryImpl(getIt<FlutterSecureStorage>());
}

@Riverpod(keepAlive: true)
Future<Identity?> currentIdentity(Ref ref) {
  return ref.watch(identityRepositoryProvider).loadCurrentIdentity();
}