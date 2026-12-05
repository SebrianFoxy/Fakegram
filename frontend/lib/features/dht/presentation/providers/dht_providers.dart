import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/di/service_locator.dart';
import '../../../identity/presentation/providers/identity_providers.dart';
import '../../../webrtc/presentation/providers/webrtc_providers.dart';
import '../../data/datasource/dht/dht_udp_client.dart';
import '../../data/repositories/dht_repository_impl.dart';
import '../../domain/entities/dht_device.dart';
import '../../domain/entities/dht_peer.dart';
import '../../domain/entities/dht_user_profile.dart';
import '../../domain/repositories/dht_repository.dart';
import '../../domain/services/dht_crypto_utils.dart';
import '../../../../core/config/api_config.dart';

part 'dht_providers.g.dart';

const _bootstrapKey = 'dht_bootstrap_peers';

@Riverpod(keepAlive: true)
Future<DhtRepository> dhtRepository(Ref ref) async {
  debugPrint('[DHT] 🔥 dhtRepository CREATED');
  final identity = await ref.read(currentIdentityProvider.future);
  if (identity == null) throw StateError('No identity');

  final webrtc = ref.read(webrtcRepositoryProvider);
  final udpClient = ref.watch(dhtUdpClientProvider);

  await udpClient.start(myPeerId: identity.peerId);

  final repo = DhtRepositoryImpl(
    webrtc: webrtc,
    localPeerId: identity.peerId,
    udpClient: udpClient,
    bootstrapPeerId: ApiConfig.bootstrapPeerId,
  );

  await repo.start();
  ref.onDispose(repo.stop);

  await _autoBootstrap(repo);

  return repo;
}

Future<void> _autoBootstrap(DhtRepository repo) async {
  try {
    final prefs = getIt<SharedPreferences>();
    final raw = prefs.getString(_bootstrapKey);

    final seeds = <DhtPeer>[
      DhtPeer(
        peerId: ApiConfig.bootstrapPeerId,
        userId: '',
        address: ApiConfig.bootstrapAddress,
      ),
    ];

    if (raw != null) {
      final list = (jsonDecode(raw) as List)
          .map((e) => DhtPeer.fromJson(e as Map<String, dynamic>))
          .toList();
      seeds.addAll(list);
    }

    await repo.bootstrap(seeds);
    debugPrint('[DHT] bootstrapped with ${seeds.length} seeds');
  } catch (e) {
    debugPrint('[DHT] bootstrap error: $e');
  }
}

@riverpod
Future<void> dhtPublishProfile(Ref ref) async {
  final identity = await ref.read(currentIdentityProvider.future);
  if (identity == null) {
    debugPrint('[DHT] publishProfile skipped: no identity');
    return;
  }

  final dht = await ref.read(dhtRepositoryProvider.future);
  final existing = await dht.findUserProfile(identity.userId);

  debugPrint('[DHT] publishing: peerId=${identity.deviceKey.peerId}, peerCount=${dht.peerCount}');

  final currentDevice = DhtDevice(
    peerId: identity.deviceKey.peerId,
    publicKey: base64Encode(identity.deviceKey.publicKey),
    lastSeen: DateTime.now(),
    isActive: true,
  );

  final devices = (existing?.devices ?? [])
      .where((d) => d.peerId != currentDevice.peerId)
      .toList()
    ..add(currentDevice);

  final unsignedProfile = DhtUserProfile(
    userId: identity.userId,
    displayName: existing?.displayName,
    masterPublicKey: base64Encode(identity.masterKey.publicKey),
    devices: devices,
    signature: '',
    updatedAt: DateTime.now(),
    sequence: (existing?.sequence ?? 0) + 1,
  );

  final signature = await DhtCryptoUtils.signProfile(
    unsignedProfile,
    identity.masterKey.privateKey,
  );
  debugPrint('DHT signature: $signature');

  final signedProfile = unsignedProfile.copyWith(signature: signature);
  debugPrint('DHT signed profile: $signedProfile');

  await dht.publishProfile(signedProfile);

  debugPrint('[DHT] profile published and signed for ${identity.userId}');
}