// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'p2p_message_local_datasource.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(p2pMessageLocalDataSource)
final p2pMessageLocalDataSourceProvider = P2pMessageLocalDataSourceProvider._();

final class P2pMessageLocalDataSourceProvider extends $FunctionalProvider<
    P2PMessageLocalDataSource,
    P2PMessageLocalDataSource,
    P2PMessageLocalDataSource> with $Provider<P2PMessageLocalDataSource> {
  P2pMessageLocalDataSourceProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'p2pMessageLocalDataSourceProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$p2pMessageLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<P2PMessageLocalDataSource> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  P2PMessageLocalDataSource create(Ref ref) {
    return p2pMessageLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(P2PMessageLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<P2PMessageLocalDataSource>(value),
    );
  }
}

String _$p2pMessageLocalDataSourceHash() =>
    r'2a25e1d88d38e710b69acc02c11581622c360814';
