// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ChatNotifier)
final chatProvider = ChatNotifierProvider._();

final class ChatNotifierProvider
    extends $NotifierProvider<ChatNotifier, ChatState> {
  ChatNotifierProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'chatProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$chatNotifierHash();

  @$internal
  @override
  ChatNotifier create() => ChatNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatState>(value),
    );
  }
}

String _$chatNotifierHash() => r'b8c3efad79244fce839fd9f32232b3e9cac6ba7d';

abstract class _$ChatNotifier extends $Notifier<ChatState> {
  ChatState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ChatState, ChatState>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<ChatState, ChatState>, ChatState, Object?, Object?>;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(chatById)
final chatByIdProvider = ChatByIdFamily._();

final class ChatByIdProvider extends $FunctionalProvider<DirectChatEntity?,
    DirectChatEntity?, DirectChatEntity?> with $Provider<DirectChatEntity?> {
  ChatByIdProvider._(
      {required ChatByIdFamily super.from, required String super.argument})
      : super(
          retry: null,
          name: r'chatByIdProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$chatByIdHash();

  @override
  String toString() {
    return r'chatByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<DirectChatEntity?> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DirectChatEntity? create(Ref ref) {
    final argument = this.argument as String;
    return chatById(
      ref,
      argument,
    );
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DirectChatEntity? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DirectChatEntity?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ChatByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chatByIdHash() => r'92263ad5e6e350e2b746df2013bece2ae82f450e';

final class ChatByIdFamily extends $Family
    with $FunctionalFamilyOverride<DirectChatEntity?, String> {
  ChatByIdFamily._()
      : super(
          retry: null,
          name: r'chatByIdProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  ChatByIdProvider call(
    String chatId,
  ) =>
      ChatByIdProvider._(argument: chatId, from: this);

  @override
  String toString() => r'chatByIdProvider';
}
