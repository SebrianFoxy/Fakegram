// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'p2p_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(serverHandshakeResolver)
final serverHandshakeResolverProvider = ServerHandshakeResolverProvider._();

final class ServerHandshakeResolverProvider
    extends $FunctionalProvider<PeerIdResolver, PeerIdResolver, PeerIdResolver>
    with $Provider<PeerIdResolver> {
  ServerHandshakeResolverProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'serverHandshakeResolverProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$serverHandshakeResolverHash();

  @$internal
  @override
  $ProviderElement<PeerIdResolver> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PeerIdResolver create(Ref ref) {
    return serverHandshakeResolver(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PeerIdResolver value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PeerIdResolver>(value),
    );
  }
}

String _$serverHandshakeResolverHash() =>
    r'93feb289103f116c00699949b1ee0225328c433f';

@ProviderFor(dhtResolver)
final dhtResolverProvider = DhtResolverProvider._();

final class DhtResolverProvider
    extends $FunctionalProvider<PeerIdResolver, PeerIdResolver, PeerIdResolver>
    with $Provider<PeerIdResolver> {
  DhtResolverProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'dhtResolverProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$dhtResolverHash();

  @$internal
  @override
  $ProviderElement<PeerIdResolver> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PeerIdResolver create(Ref ref) {
    return dhtResolver(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PeerIdResolver value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PeerIdResolver>(value),
    );
  }
}

String _$dhtResolverHash() => r'17cfec76fd7345e059d799f417e86f8dba12b3e7';

@ProviderFor(p2pConnectionManager)
final p2pConnectionManagerProvider = P2pConnectionManagerProvider._();

final class P2pConnectionManagerProvider extends $FunctionalProvider<
    P2PConnectionManager,
    P2PConnectionManager,
    P2PConnectionManager> with $Provider<P2PConnectionManager> {
  P2pConnectionManagerProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'p2pConnectionManagerProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$p2pConnectionManagerHash();

  @$internal
  @override
  $ProviderElement<P2PConnectionManager> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  P2PConnectionManager create(Ref ref) {
    return p2pConnectionManager(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(P2PConnectionManager value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<P2PConnectionManager>(value),
    );
  }
}

String _$p2pConnectionManagerHash() =>
    r'36574b12515e3be550b01a585461b23cad1ffd19';
