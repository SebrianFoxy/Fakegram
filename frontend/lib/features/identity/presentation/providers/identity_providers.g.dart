// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'identity_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(identityRepository)
final identityRepositoryProvider = IdentityRepositoryProvider._();

final class IdentityRepositoryProvider extends $FunctionalProvider<
    IdentityRepository,
    IdentityRepository,
    IdentityRepository> with $Provider<IdentityRepository> {
  IdentityRepositoryProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'identityRepositoryProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$identityRepositoryHash();

  @$internal
  @override
  $ProviderElement<IdentityRepository> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  IdentityRepository create(Ref ref) {
    return identityRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IdentityRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IdentityRepository>(value),
    );
  }
}

String _$identityRepositoryHash() =>
    r'6c9f8a21392b8dfaa653ecefb746aeffbb6448d2';

@ProviderFor(currentIdentity)
final currentIdentityProvider = CurrentIdentityProvider._();

final class CurrentIdentityProvider extends $FunctionalProvider<
        AsyncValue<Identity?>, Identity?, FutureOr<Identity?>>
    with $FutureModifier<Identity?>, $FutureProvider<Identity?> {
  CurrentIdentityProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'currentIdentityProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$currentIdentityHash();

  @$internal
  @override
  $FutureProviderElement<Identity?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Identity?> create(Ref ref) {
    return currentIdentity(ref);
  }
}

String _$currentIdentityHash() => r'0e58b1114b9940767a8b8a904bd599557bc75350';
