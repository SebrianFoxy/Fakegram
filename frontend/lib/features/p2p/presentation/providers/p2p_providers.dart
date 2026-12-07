import 'package:fakegram/features/p2p/data/services/dht_handshake_strategy.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../auth/presentation/providers/user_providers.dart';
import '../../../dht/presentation/providers/dht_providers.dart';
import '../../../identity/presentation/providers/identity_providers.dart';
import '../../../webrtc/presentation/providers/webrtc_providers.dart';
import '../../data/services/dht_handshake_resolver.dart';
import '../../data/services/p2p_connection_manager.dart';
import '../../data/services/server_handshake_resolver.dart';
import '../../data/services/server_handshake_strategy.dart';
import '../../domain/services/peer_id_resolver.dart';

part 'p2p_providers.g.dart';

@Riverpod(keepAlive: true)
PeerIdResolver serverHandshakeResolver(Ref ref) {
  final wsSignaling = ref.watch(websocketSignalingDatasourceProvider);

  return ServerHandshakeResolver(
    signaling: wsSignaling,
    getMyPeerId: () async {
      final identity = await ref.read(currentIdentityProvider.future);
      if (identity == null) throw StateError('No identity');
      return identity.peerId;
    },
    getMyUserId: () async {
      final userId = ref.read(currentUserIdProvider);
      if (userId == null) throw StateError('No user');
      return userId;
    },
  );
}

@Riverpod(keepAlive: true)
PeerIdResolver dhtResolver(Ref ref) =>
    DhtResolver(
          (myPeerId) => ref.read(dhtRepositoryProvider.future),
          () async {
    final identity = await ref.read(currentIdentityProvider.future);
    if (identity == null) throw StateError('No identity');
    return identity.peerId;
  },
);

@Riverpod(keepAlive: true)
P2PConnectionManager p2pConnectionManager(Ref ref) {
  final isOnline = true;
  final pool = ref.watch(peerConnectionPoolProvider);
  final wsSignaling = ref.watch(websocketSignalingDatasourceProvider);
  final udpSignaling = ref.watch(p2pSignalingDatasourceProvider);

  return P2PConnectionManager(
    strategies: [
      if (isOnline)
        ServerHandshakeStrategy(
          ref.watch(serverHandshakeResolverProvider),
          pool,
          wsSignaling
        ),
        DhtStrategy(
          ref.watch(dhtResolverProvider),
          pool,
          udpSignaling
        ),
      // RelayStrategy(...) — future
    ],
  );
}