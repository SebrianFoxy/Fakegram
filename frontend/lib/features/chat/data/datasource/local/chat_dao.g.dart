// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_dao.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(chatDao)
final chatDaoProvider = ChatDaoProvider._();

final class ChatDaoProvider
    extends $FunctionalProvider<ChatDao, ChatDao, ChatDao>
    with $Provider<ChatDao> {
  ChatDaoProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'chatDaoProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$chatDaoHash();

  @$internal
  @override
  $ProviderElement<ChatDao> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ChatDao create(Ref ref) {
    return chatDao(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatDao value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatDao>(value),
    );
  }
}

String _$chatDaoHash() => r'07c12eb92dae63235fc768a05ada9ff534676306';
