import 'package:freezed_annotation/freezed_annotation.dart';
import 'message_read_info_entity.dart';

part 'message_entity.freezed.dart';
part 'message_entity.g.dart';

enum MessageStatus {
  none,
  sending,
  sent,
  read,
  error,
}

@freezed
abstract class MessageEntity with _$MessageEntity {
  const factory MessageEntity({
    required String id,
    required String chatId,
    required String senderId,
    required String messageText,
    required String messageType,
    required String? replyToMessageId,
    MessageEntity? replyToMessage,
    required bool isEdited,
    required bool isDeleted,
    required bool isRead,
    required DateTime createdAt,
    required DateTime? readAt,
    List<MessageReadInfoEntity>? readBy,
    required String senderName,
    required String senderSurname,
    required String senderNickname,
    required String? senderAvatarUrl,
    @Default(MessageStatus.none) MessageStatus status,
  }) = _MessageEntity;

  const MessageEntity._();

  factory MessageEntity.fromJson(Map<String, dynamic> json) =>
      _$MessageEntityFromJson(json);

  factory MessageEntity.p2pLocal({
    required String id,
    required String chatId,
    required String senderId,
    required String text,
    required DateTime createdAt,
    MessageEntity? replyToMessage,
    String messageType = 'text',
    String senderName = '',
    String senderSurname = '',
    String senderNickname = '',
    String? senderAvatarUrl,
  }) =>
      MessageEntity(
        id: id,
        chatId: chatId,
        senderId: senderId,
        messageText: text,
        messageType: messageType,
        replyToMessageId: replyToMessage?.id,
        replyToMessage: replyToMessage,
        isEdited: false,
        isDeleted: false,
        isRead: true,
        createdAt: createdAt,
        readAt: createdAt,
        readBy: null,
        senderName: senderName,
        senderSurname: senderSurname,
        senderNickname: senderNickname,
        senderAvatarUrl: senderAvatarUrl,
        status: MessageStatus.sent,
      );

  factory MessageEntity.p2pRemote({
    required String id,
    required String chatId,
    required String peerId,
    required String text,
    required DateTime createdAt,
    MessageEntity? replyToMessage,
    String messageType = 'text',
    String senderName = '',
    String senderSurname = '',
    String senderNickname = '',
    String? senderAvatarUrl,
  }) =>
      MessageEntity.p2pLocal(
        id: id,
        chatId: chatId,
        senderId: peerId,
        text: text,
        createdAt: createdAt,
        replyToMessage: replyToMessage,
        messageType: messageType,
        senderName: senderName,
        senderSurname: senderSurname,
        senderNickname: senderNickname,
        senderAvatarUrl: senderAvatarUrl,
      );
}