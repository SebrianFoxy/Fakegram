import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/config/api_config.dart';
import '../../../../core/di/service_locator.dart';
import '../../../auth/domain/services/user_service.dart';
import '../../../dht/data/datasource/dht/dht_udp_client.dart';
import '../../../identity/domain/entities/identity.dart';
import '../../../identity/presentation/providers/identity_providers.dart';
import '../../../p2p/presentation/providers/p2p_providers.dart';
import '../../../websocket/presentation/notifier/websocket_notifier.dart';
import '../../data/datasources/peer_connection_pool.dart';
import '../../data/datasources/signaling_datasource.dart';
import '../../data/datasources/udp_signaling_datasource.dart';
import '../../data/datasources/websocket_signaling_datasource.dart';
import '../../data/repositories/webrtc_repository_impl.dart';
import '../../domain/repositories/webrtc_repository.dart';

final websocketSignalingDatasourceProvider = Provider<WebSocketSignalingDatasource>((ref) {
  final ws = ref.watch(webSocketRepositoryProvider);
  final datasource = WebSocketSignalingDatasource(ws);
  ref.onDispose(() => unawaited(datasource.dispose()));
  return datasource;
});

final dhtUdpClientProvider = Provider<DhtUdpClient>((ref) {
  final client = DhtUdpClient(
    serverHost: ApiConfig.bootstrapHost,
    serverPort: ApiConfig.bootstrapPort,
  );
  ref.onDispose(() => unawaited(client.dispose()));

  ref.listen<AsyncValue<dynamic>>(
    currentIdentityProvider,
        (_, identityAsync) {
      final identity = identityAsync.value;
      if (identity != null) {
        unawaited(client.start(myPeerId: identity.peerId as String));
      }
    },
    fireImmediately: true,
  );

  return client;
});

final p2pSignalingDatasourceProvider = Provider<SignalingDatasource>((ref) {
  final udp = ref.watch(dhtUdpClientProvider);
  final ds = UdpSignalingDatasource(udpClient: udp);
  ref.onDispose(() => unawaited(ds.dispose()));
  return ds;
});

final peerConnectionPoolProvider = Provider<PeerConnectionPool>((ref) {
  final wsSignaling = ref.watch(websocketSignalingDatasourceProvider);
  final udpSignaling = ref.watch(p2pSignalingDatasourceProvider);

  final pool = PeerConnectionPool(
    wsSignaling: wsSignaling,
    udpSignaling: udpSignaling,
    getMyPeerId: () async {
      final identity = await ref.read(currentIdentityProvider.future);
      if (identity == null) throw StateError('Current identity is not available');
      return identity.peerId;
    },
    getMyUserId: () async {
      final userId = await getIt<UserService>().getUserId();
      if (userId == null || userId.isEmpty) {
        throw StateError('Current user ID is not available');
      }
      return userId;
    },
  );

  ref.onDispose(() => unawaited(pool.dispose()));
  return pool;
});

final webrtcRepositoryProvider = Provider<WebrtcRepository>((ref) {
  final pool = ref.watch(peerConnectionPoolProvider);
  final p2pManager = ref.watch(p2pConnectionManagerProvider);
  return WebrtcRepositoryImpl(pool, p2pManager);
});

final p2pIncomingProvider = StreamProvider<IncomingP2P>((ref) {
  final repository = ref.watch(webrtcRepositoryProvider);
  return repository.incoming;
});

final p2pConnectionStateProvider = StreamProvider<P2PConnectionState>((ref) {
  final repository = ref.watch(webrtcRepositoryProvider);
  return repository.stateChanges;
});

final p2pBootstrapProvider = Provider<void>((ref) {
  debugPrint('🚀 P2P bootstrap CREATED');

  final repository = ref.watch(webrtcRepositoryProvider);

  final incomingSub = repository.incoming.listen(
        (msg) {
      final text = utf8.decode(msg.data, allowMalformed: true);
      debugPrint('📩 P2P от ${msg.peerId}: "$text"');
    },
    onError: (error, stack) {
      debugPrint('❌ P2P incoming error: $error');
      debugPrint('$stack');
    },
  );

  final stateSub = repository.stateChanges.listen(
        (state) {
      debugPrint('🔌 P2P ${state.peerId} open=${state.isOpen}');
    },
    onError: (error, stack) {
      debugPrint('❌ P2P state error: $error');
    },
  );

  ref.onDispose(() {
    debugPrint('🛑 P2P bootstrap DISPOSE');
    unawaited(incomingSub.cancel());
    unawaited(stateSub.cancel());
  });
});