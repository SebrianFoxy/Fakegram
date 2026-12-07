// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dht_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dhtRepository)
final dhtRepositoryProvider = DhtRepositoryProvider._();

final class DhtRepositoryProvider extends $FunctionalProvider<
        AsyncValue<DhtRepository>, DhtRepository, FutureOr<DhtRepository>>
    with $FutureModifier<DhtRepository>, $FutureProvider<DhtRepository> {
  DhtRepositoryProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'dhtRepositoryProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$dhtRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<DhtRepository> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<DhtRepository> create(Ref ref) {
    return dhtRepository(ref);
  }
}

String _$dhtRepositoryHash() => r'0aa543926b397a62282f86d792a7423401fd2270';

@ProviderFor(dhtPublishProfile)
final dhtPublishProfileProvider = DhtPublishProfileProvider._();

final class DhtPublishProfileProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  DhtPublishProfileProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'dhtPublishProfileProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$dhtPublishProfileHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return dhtPublishProfile(ref);
  }
}

String _$dhtPublishProfileHash() => r'd7d4cf2d763f5b62dd6ab8cabfbf29e2c3464934';
