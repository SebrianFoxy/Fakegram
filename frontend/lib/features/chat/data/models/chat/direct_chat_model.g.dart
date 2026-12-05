// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'direct_chat_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DirectChatModel _$DirectChatModelFromJson(Map<String, dynamic> json) =>
    _DirectChatModel(
      id: json['id'] as String,
      chatType: json['chat_type'] as String,
      title: json['title'] as String? ?? '',
      avatarUrl: json['avatar_url'] as String?,
      lastMessage: json['last_message'] == null
          ? null
          : LastMessageModel.fromJson(
              json['last_message'] as Map<String, dynamic>),
      unreadCount: (json['unread_count'] as num?)?.toInt() ?? 0,
      otherUser: json['other_user'] == null
          ? null
          : ChatUserModel.fromJson(json['other_user'] as Map<String, dynamic>),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$DirectChatModelToJson(_DirectChatModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'chat_type': instance.chatType,
      'title': instance.title,
      'avatar_url': instance.avatarUrl,
      'last_message': instance.lastMessage,
      'unread_count': instance.unreadCount,
      'other_user': instance.otherUser,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
