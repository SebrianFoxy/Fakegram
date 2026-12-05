import 'package:dio/dio.dart';
import 'package:fakegram/features/auth/data/datasources/local/user_local_datasource.dart';
import 'package:fakegram/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/error_handling/error_handler.dart';
import '../../../../core/network/error_handling/exceptions.dart';
import '../../../dht/presentation/providers/dht_providers.dart';
import '../../../identity/presentation/providers/identity_providers.dart';
import '../../../webrtc/presentation/providers/webrtc_providers.dart';
import '../../../websocket/presentation/notifier/websocket_notifier.dart';
import '../providers/user_providers.dart';

part 'auth_notifier.freezed.dart';
part 'auth_notifier.g.dart';
part 'auth_state.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() {
    ref.listen<String?>(currentUserIdProvider, (prev, next) {
      if (next != null && next != prev) {
        _publishDhtProfile(next);
      }
    });

    _checkAuth();
    return const AuthState.loading();
  }

  Future<void> _checkAuth() async {
    try{
      await getIt<AuthRepository>().refreshTokenUpdate();

      final userId = ref.read(currentUserIdProvider);
      if (userId != null) {
        await _ensureIdentityExists(userId);
      }

      state = AuthState.authenticated();

      _activateP2P();

      await Future.delayed(const Duration(milliseconds: 100));

      ref.read(webSocketProvider.notifier).connect();
    } on AppException catch(error) {
      debugPrint('Auth check failed: ${error.message}');
      state = AuthState.initial();
    } on DioException catch(error) {
      debugPrint('CheckAuthError: $error');
      if (error.response?.statusCode == 401) {
        await getIt<AuthRepository>().logout();
        state = AuthState.initial();
      }
      else{
        state = AuthState.initial();
      }
    } catch (error) {
      debugPrint('LoginError: $error');
      state = AuthState.initial();
    }
  }

  Future<void> login(String email, String password) async {
    state = const AuthState.loading();
    try {
      final authRepository = getIt<AuthRepository>();
      final result = await authRepository.login(email: email, password: password);

      await _ensureIdentityExists(result.user.id);

      ref.read(currentUserIdProvider.notifier).setUserId(result.user.id);

      state = AuthState.authenticated();

      _activateP2P();

      await Future.delayed(const Duration(milliseconds: 50));
      ref.read(webSocketProvider.notifier).connect();
    } on DioException catch(error) {
      final exception = ErrorHandler.handleDioError(error);
      state = AuthState.initial(error: exception.message);
    } catch (error) {
      final exception = ErrorHandler.handleError(error);
      state = AuthState.initial(error: exception.message);
    }
  }

  Future<void> registration(
      String email,
      String firstName,
      String lastName,
      String nickname,
      String password,) async {
    state = const AuthState.loading();
    try{
      final authRepository = getIt<AuthRepository>();

      await authRepository.register(
          email: email,
          password: password,
          name: firstName,
          surname: lastName,
          nickname: nickname
      );

      state = AuthState.registrationSuccess();
      state = AuthState.initial();
    } catch (error) {
      debugPrint('RegistrationError: $error');
      final exception = ErrorHandler.handleError(error);
      state = AuthState.initial(error: exception.message);
    }
  }

  Future<void> logout() async {
    try {
      await ref.read(webSocketProvider.notifier).disconnect();

      await _deactivateP2P();
      await _clearLocalDatabase();

      await getIt<UserLocalDatasource>().deleteUserInfo();
      await getIt<AuthRepository>().logout();

      ref.invalidate(currentIdentityProvider);
      ref.invalidate(identityRepositoryProvider);
      ref.invalidate(dhtPublishProfileProvider);

      ref.read(currentUserIdProvider.notifier).clear();

      state = const AuthState.initial();
    } catch (error) {
      debugPrint('LogoutError: $error');
      state = const AuthState.initial();
    }
  }

  Future<void> _clearLocalDatabase() async {
    try {
      final db = getIt<AppDatabase>();
      await db.transaction(() async {
        await db.delete(db.messages).go();
        await db.delete(db.chats).go();
      });
    } catch (e) {
      debugPrint('❌ Failed to clear local DB: $e');
    }
  }

  void _activateP2P() {
    debugPrint('🚀 Activating P2P');
    ref.read(p2pBootstrapProvider);
  }

  Future<void> _deactivateP2P() async {
    debugPrint('🛑 Deactivating P2P');

    ref.invalidate(p2pBootstrapProvider);
    ref.invalidate(peerConnectionPoolProvider);
    ref.invalidate(dhtRepositoryProvider);
  }

  Future<void> _publishDhtProfile(String userId) async {
    Future.microtask(() async {
      try {
        final identity = await ref.read(currentIdentityProvider.future);
        if (identity == null) {
          debugPrint('[Auth] DHT publish skipped: no identity');
          return;
        }
        await ref.read(dhtPublishProfileProvider.future);
        debugPrint('✅ [Auth] DHT profile published for $userId');
      } catch (e) {
        debugPrint('⚠️ [Auth] DHT publish failed: $e');
      }
    });
  }

  Future<void> _ensureIdentityExists(String serverUserId) async {
    final repo = ref.read(identityRepositoryProvider);
    final existing = await repo.loadCurrentIdentity();
    if (existing != null) {
      debugPrint('[Identity] already exists: peerId=${existing.peerId}');
      return;
    }

    final result = await repo.createNewIdentity(userIdOverride: serverUserId);
    debugPrint('[Identity] created for $serverUserId');
    debugPrint('[Identity] result: $result');
    debugPrint('[Identity] peerId: ${result.identity.peerId}');
    debugPrint('[Identity] MNEMONIC: ${result.mnemonic}');

    ref.invalidate(currentIdentityProvider);
  }
}

