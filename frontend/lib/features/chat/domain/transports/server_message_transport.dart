import 'dart:async';
import 'package:fakegram/features/auth/domain/entities/user_entity.dart';
import 'package:fakegram/features/chat/domain/transports/transport_events.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/di/service_locator.dart';
import '../../../websocket/presentation/notifier/websocket_notifier.dart';
import '../../../websocket/presentation/providers/websocket_providers.dart';
import '../../data/models/message/message_detail_model.dart';
import '../entities/message_entity.dart';
import '../entities/message_read_entity.dart';
import '../entities/pagination_messages_entity.dart';
import '../repositories/message_repository.dart';
import 'message_transport.dart';

part 'server_message_transport.g.dart';

@riverpod
ServerMessageTransport serverMessageTransport(Ref ref) {
  final transport = ServerMessageTransport(
    repository: getIt<MessageRepository>(),
    ref: ref,
  );
  ref.onDispose(transport.dispose);
  return transport;
}

class ServerMessageTransport implements MessageTransport {
  ServerMessageTransport({
    required MessageRepository repository,
    required Ref ref,
  })  : _repo = repository,
        _ref = ref {
    _wireSocketListeners();
  }

  final MessageRepository _repo;
  final Ref _ref;

  final _incoming = StreamController<MessageEntity>.broadcast();
  final _reads = StreamController<ReadReceipt>.broadcast();
  final _deletes = StreamController<DeletedEvent>.broadcast();
  final _edits = StreamController<EditedEvent>.broadcast();

  void _wireSocketListeners() {
    _ref.listen<Map<String, dynamic>?>(newMessageFromSocketProvider, (_, next) {
      if (next == null) return;
      final action = next['action'] as String?;
      if (action != 'new_message') return;
      final messageData = next['message'] as Map<String, dynamic>?;
      if (messageData == null) return;
      try {
        _incoming.add(MessageDetailModel.fromJson(messageData).toEntity());
      } catch (e) {
        debugPrint('ServerMessageTransport new_message parse error: $e');
      }
    });

    _ref.listen<Map<String, dynamic>?>(messageReadProvider, (_, next) {
      if (next == null) return;
      try {
        final r = MessageReadEntity.fromJson(next);
        _reads.add(ReadReceipt(
          chatId: r.chatId,
          userId: r.userId,
          lastReadMessageId: r.lastReadMessageId,
          readAt: r.readAt,
          readAll: false,
        ));
      } catch (e) {
        debugPrint('ServerMessageTransport read parse error: $e');
      }
    });

    _ref.listen<Map<String, dynamic>?>(messageReadAllProvider, (_, next) {
      if (next == null) return;
      final chatId = next['chat_id'] as String?;
      final userId = next['user_id'] as String?;
      if (chatId == null || userId == null) return;
      _reads.add(ReadReceipt(
        chatId: chatId,
        userId: userId,
        lastReadMessageId: '',
        readAt: DateTime.now(),
        readAll: true,
      ));
    });

    _ref.listen<Map<String, dynamic>?>(messageDeletedProvider, (_, next) {
      if (next == null) return;
      final chatId = next['chat_id'] as String?;
      final messageId = next['message_id'] as String?;
      final deletedBy = next['deleted_by'] as String?;
      final action = next['action'] as String?;
      if (chatId == null || messageId == null) return;
      _deletes.add(DeletedEvent(
        chatId: chatId,
        messageId: messageId,
        deletedBy: deletedBy ?? '',
        confirm: action == 'message_deleted_confirm',
      ));
    });

    _ref.listen<Map<String, dynamic>?>(messageEditedProvider, (_, next) {
      if (next == null) return;
      final chatId = next['chat_id'] as String?;
      final editedBy = next['edited_by'] as String?;
      final messageData = next['message'] as Map<String, dynamic>?;
      if (chatId == null || messageData == null) return;
      try {
        _edits.add(EditedEvent(
          chatId: chatId,
          message: MessageDetailModel.fromJson(messageData).toEntity(),
          editedBy: editedBy ?? '',
        ));
      } catch (e) {
        debugPrint('ServerMessageTransport edit parse error: $e');
      }
    });
  }

  @override
  Future<PaginationMessagesEntity> loadInitial({
    required String chatId,
    String? cursor,
    int limit = 40,
  }) =>
      _repo.getInitialMessages(chatId: chatId, cursor: cursor, limit: limit);

  @override
  Future<PaginationMessagesEntity> loadOlder({
    required String chatId,
    required String cursor,
    int limit = 40,
  }) =>
      _repo.getOlderMessages(chatId: chatId, cursor: cursor, limit: limit);

  @override
  Future<PaginationMessagesEntity> loadNewer({
    required String chatId,
    required String cursor,
    int limit = 40,
  }) =>
      _repo.getNewerMessages(chatId: chatId, cursor: cursor, limit: limit);

  @override
  Future<MessageEntity> send({
    required String chatId,
    required String text,
    required String type,
    String? replyToMessageId,
    MessageEntity? replyToMessage,
    UserEntity? senderUser,
  }) =>
      _repo.sendMessage(
        chatId: chatId,
        messageText: text,
        messageType: type,
        replyToMessageId: replyToMessageId ?? '',
      );

  @override
  Future<MessageEntity> edit({
    required String messageId,
    required String text,
  }) =>
      _repo.editMessage(messageId: messageId, newMessageText: text);

  @override
  Future<void> delete({required String messageId}) =>
      _repo.deleteMessage(messageId: messageId);

  @override
  Stream<MessageEntity> incoming(String chatId) => _incoming.stream;

  @override
  Stream<ReadReceipt> readReceipts(String chatId) => _reads.stream;

  @override
  Stream<DeletedEvent> deletions(String chatId) => _deletes.stream;

  @override
  Stream<EditedEvent> edits(String chatId) => _edits.stream;

  @override
  Future<void> sendReadReceipt({
    required String chatId,
    required String lastReadMessageId,
    required bool readAll,
  }) async {
    final ws = _ref.read(webSocketProvider.notifier);
    if (readAll) {
      ws.sendMessageAllRead(chatId);
    } else {
      ws.sendMessageRead(chatId, lastReadMessageId);
    }
  }

  @override
  void dispose() {
    _incoming.close();
    _reads.close();
    _deletes.close();
    _edits.close();
  }
}