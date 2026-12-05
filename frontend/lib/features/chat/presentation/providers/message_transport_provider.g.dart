// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_transport_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(messageTransport)
final messageTransportProvider = MessageTransportFamily._();

final class MessageTransportProvider extends $FunctionalProvider<
    MessageTransport,
    MessageTransport,
    MessageTransport> with $Provider<MessageTransport> {
  MessageTransportProvider._(
      {required MessageTransportFamily super.from,
      required String super.argument})
      : super(
          retry: null,
          name: r'messageTransportProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$messageTransportHash();

  @override
  String toString() {
    return r'messageTransportProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<MessageTransport> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MessageTransport create(Ref ref) {
    final argument = this.argument as String;
    return messageTransport(
      ref,
      argument,
    );
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MessageTransport value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MessageTransport>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is MessageTransportProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$messageTransportHash() => r'603a4bc9a512463ec82a10a305d8b0611b572135';

final class MessageTransportFamily extends $Family
    with $FunctionalFamilyOverride<MessageTransport, String> {
  MessageTransportFamily._()
      : super(
          retry: null,
          name: r'messageTransportProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  MessageTransportProvider call(
    String chatId,
  ) =>
      MessageTransportProvider._(argument: chatId, from: this);

  @override
  String toString() => r'messageTransportProvider';
}
