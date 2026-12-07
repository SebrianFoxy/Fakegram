// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'p2p_message_transport.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(p2pMessageTransport)
final p2pMessageTransportProvider = P2pMessageTransportFamily._();

final class P2pMessageTransportProvider extends $FunctionalProvider<
    P2PMessageTransport,
    P2PMessageTransport,
    P2PMessageTransport> with $Provider<P2PMessageTransport> {
  P2pMessageTransportProvider._(
      {required P2pMessageTransportFamily super.from,
      required (
        String,
        String,
        String,
      )
          super.argument})
      : super(
          retry: null,
          name: r'p2pMessageTransportProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$p2pMessageTransportHash();

  @override
  String toString() {
    return r'p2pMessageTransportProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<P2PMessageTransport> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  P2PMessageTransport create(Ref ref) {
    final argument = this.argument as (
      String,
      String,
      String,
    );
    return p2pMessageTransport(
      ref,
      argument.$1,
      argument.$2,
      argument.$3,
    );
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(P2PMessageTransport value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<P2PMessageTransport>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is P2pMessageTransportProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$p2pMessageTransportHash() =>
    r'4a6fcebb83ab9a4790d997821122e599b3ff791f';

final class P2pMessageTransportFamily extends $Family
    with
        $FunctionalFamilyOverride<
            P2PMessageTransport,
            (
              String,
              String,
              String,
            )> {
  P2pMessageTransportFamily._()
      : super(
          retry: null,
          name: r'p2pMessageTransportProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  P2pMessageTransportProvider call(
    String chatId,
    String remotePeerId,
    String remoteUserId,
  ) =>
      P2pMessageTransportProvider._(argument: (
        chatId,
        remotePeerId,
        remoteUserId,
      ), from: this);

  @override
  String toString() => r'p2pMessageTransportProvider';
}
