// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessageEntity _$MessageEntityFromJson(Map<String, dynamic> json) =>
    _MessageEntity(
      id: json['id'] as String,
      chatId: json['chatId'] as String,
      senderId: json['senderId'] as String,
      messageText: json['messageText'] as String,
      messageType: json['messageType'] as String,
      replyToMessageId: json['replyToMessageId'] as String?,
      replyToMessage: json['replyToMessage'] == null
          ? null
          : MessageEntity.fromJson(
              json['replyToMessage'] as Map<String, dynamic>),
      isEdited: json['isEdited'] as bool,
      isDeleted: json['isDeleted'] as bool,
      isRead: json['isRead'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      readAt: json['readAt'] == null
          ? null
          : DateTime.parse(json['readAt'] as String),
      readBy: (json['readBy'] as List<dynamic>?)
          ?.map(
              (e) => MessageReadInfoEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      senderName: json['senderName'] as String,
      senderSurname: json['senderSurname'] as String,
      senderNickname: json['senderNickname'] as String,
      senderAvatarUrl: json['senderAvatarUrl'] as String?,
      status: $enumDecodeNullable(_$MessageStatusEnumMap, json['status']) ??
          MessageStatus.none,
    );

Map<String, dynamic> _$MessageEntityToJson(_MessageEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'chatId': instance.chatId,
      'senderId': instance.senderId,
      'messageText': instance.messageText,
      'messageType': instance.messageType,
      'replyToMessageId': instance.replyToMessageId,
      'replyToMessage': instance.replyToMessage,
      'isEdited': instance.isEdited,
      'isDeleted': instance.isDeleted,
      'isRead': instance.isRead,
      'createdAt': instance.createdAt.toIso8601String(),
      'readAt': instance.readAt?.toIso8601String(),
      'readBy': instance.readBy,
      'senderName': instance.senderName,
      'senderSurname': instance.senderSurname,
      'senderNickname': instance.senderNickname,
      'senderAvatarUrl': instance.senderAvatarUrl,
      'status': _$MessageStatusEnumMap[instance.status]!,
    };

const _$MessageStatusEnumMap = {
  MessageStatus.none: 'none',
  MessageStatus.sending: 'sending',
  MessageStatus.sent: 'sent',
  MessageStatus.read: 'read',
  MessageStatus.error: 'error',
};
