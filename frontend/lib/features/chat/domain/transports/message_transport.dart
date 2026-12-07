import 'package:fakegram/features/auth/domain/entities/user_entity.dart';
import 'package:fakegram/features/chat/domain/transports/transport_events.dart';
import '../entities/message_entity.dart';
import '../entities/pagination_messages_entity.dart';

abstract interface class MessageTransport {
  Future<PaginationMessagesEntity> loadInitial({
    required String chatId,
    String? cursor,
    int limit,
  });

  Future<PaginationMessagesEntity> loadOlder({
    required String chatId,
    required String cursor,
    int limit,
  });

  Future<PaginationMessagesEntity> loadNewer({
    required String chatId,
    required String cursor,
    int limit,
  });

  Future<MessageEntity> send({
    required String chatId,
    required String text,
    required String type,
    String? replyToMessageId,
    MessageEntity? replyToMessage,
    UserEntity? senderUser,
  });

  Future<MessageEntity> edit({
    required String messageId,
    required String text,
  });

  Future<void> delete({required String messageId});

  Stream<MessageEntity> incoming(String chatId);

  Stream<ReadReceipt> readReceipts(String chatId);

  Stream<DeletedEvent> deletions(String chatId);

  Stream<EditedEvent> edits(String chatId);

  Future<void> sendReadReceipt({
    required String chatId,
    required String lastReadMessageId,
    required bool readAll,
  });

  void dispose();
}