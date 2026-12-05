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

String _$dhtRepositoryHash() => r'ab2394a9f0672dbd36de2949246d30393e7d1fb7';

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

String _$dhtPublishProfileHash() => r'5361f0e88d4a83564645316f02dafc3b876a3d80';
