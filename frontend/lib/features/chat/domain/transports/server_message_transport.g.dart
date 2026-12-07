// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_message_transport.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(serverMessageTransport)
final serverMessageTransportProvider = ServerMessageTransportProvider._();

final class ServerMessageTransportProvider extends $FunctionalProvider<
    ServerMessageTransport,
    ServerMessageTransport,
    ServerMessageTransport> with $Provider<ServerMessageTransport> {
  ServerMessageTransportProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'serverMessageTransportProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$serverMessageTransportHash();

  @$internal
  @override
  $ProviderElement<ServerMessageTransport> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ServerMessageTransport create(Ref ref) {
    return serverMessageTransport(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ServerMessageTransport value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ServerMessageTransport>(value),
    );
  }
}

String _$serverMessageTransportHash() =>
    r'33334235d47653fbed01ec46536cdc0f07316848';
