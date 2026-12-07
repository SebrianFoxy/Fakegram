import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:flutter/cupertino.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../../core/database/app_database.dart';
import '../../../domain/entities/message_entity.dart';
import '../../../domain/entities/message_read_info_entity.dart';

part 'p2p_message_local_datasource.g.dart';

@riverpod
P2PMessageLocalDataSource p2pMessageLocalDataSource(Ref ref) {
  return P2PMessageLocalDataSource(ref.watch(appDatabaseProvider));
}

class P2PMessageLocalDataSource {
  P2PMessageLocalDataSource(this._db);

  final AppDatabase _db;

  Future<List<MessageEntity>> getMessages(String chatId) async {
    debugPrint('Вызвался local datasource getMessages');
    final rows = await (_db.select(_db.messages)
      ..where((t) => t.chatId.equals(chatId))
      ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();

    final messages = rows.map(_toEntity).toList();
    return _attachReplies(messages);
  }

  Future<MessageEntity?> getMessage(String messageId) async {
    debugPrint('Вызвался local datasource getMessage');
    final row = await (_db.select(_db.messages)
      ..where((t) => t.id.equals(messageId)))
        .getSingleOrNull();

    return row == null ? null : _toEntity(row);
  }

  Future<void> saveMessage(String chatId, MessageEntity message) async {
    debugPrint('Вызвался local datasource saveMessage');
    await _db.into(_db.messages).insertOnConflictUpdate(_toRow(message));
  }

  Future<MessageEntity> updateMessage(
      String messageId, MessageEntity Function(MessageEntity) transform) async {
    debugPrint('Вызвался local datasource updateMessage');
    final row = await (_db.select(_db.messages)
      ..where((t) => t.id.equals(messageId)))
        .getSingleOrNull();

    if (row == null) {
      throw StateError('Message $messageId not found');
    }

    final existing = _toEntity(row);
    final updated = transform(existing);

    await _db.into(_db.messages).insertOnConflictUpdate(_toRow(updated));

    if (updated.replyToMessageId != null && updated.replyToMessage == null) {
      final replyRow = await (_db.select(_db.messages)
        ..where((t) => t.id.equals(updated.replyToMessageId!)))
          .getSingleOrNull();

      if (replyRow != null) {
        return updated.copyWith(replyToMessage: _toEntity(replyRow));
      }
    }

    return updated;
  }

  Future<void> deleteMessage(String messageId) async {
    debugPrint('Вызвался local datasource deleteMessage');
    await (_db.delete(_db.messages)..where((t) => t.id.equals(messageId))).go();
  }

  Future<void> clearChat(String chatId) async {
    debugPrint('Вызвался local datasource clearChat');
    await (_db.delete(_db.messages)..where((t) => t.chatId.equals(chatId))).go();
  }

  List<MessageEntity> _attachReplies(List<MessageEntity> messages) {
    final byId = {for (final m in messages) m.id: m};

    return messages.map((m) {
      if (m.replyToMessageId == null) return m;
      final reply = byId[m.replyToMessageId];
      if (reply == null) return m;
      return m.copyWith(replyToMessage: reply);
    }).toList();
  }

  MessageEntity _toEntity(Message row) {
    return MessageEntity(
      id: row.id,
      chatId: row.chatId,
      senderId: row.senderId,
      messageText: row.messageText,
      messageType: row.messageType,
      replyToMessageId: row.replyToMessageId,
      replyToMessage: null,
      isEdited: row.isEdited,
      isDeleted: row.isDeleted,
      isRead: row.isRead,
      createdAt: row.createdAt,
      readAt: row.readAt,
      readBy: row.readByJson != null
          ? (jsonDecode(row.readByJson!) as List)
          .map((e) => MessageReadInfoEntity.fromJson(
        e as Map<String, dynamic>,
      )).toList() : null,
      senderName: row.senderName,
      senderSurname: row.senderSurname,
      senderNickname: row.senderNickname,
      senderAvatarUrl: row.senderAvatarUrl,
      status: MessageStatus.values.firstWhere(
            (s) => s.name == row.status,
        orElse: () => MessageStatus.none,
      ),
    );
  }

  MessagesCompanion _toRow(MessageEntity m) {
    return MessagesCompanion(
      id: Value(m.id),
      chatId: Value(m.chatId),
      senderId: Value(m.senderId),
      messageText: Value(m.messageText),
      messageType: Value(m.messageType),
      replyToMessageId: Value(m.replyToMessageId),
      isEdited: Value(m.isEdited),
      isDeleted: Value(m.isDeleted),
      isRead: Value(m.isRead),
      createdAt: Value(m.createdAt),
      readAt: Value(m.readAt),
      updatedAt: Value(DateTime.now()),
      senderName: Value(m.senderName),
      senderSurname: Value(m.senderSurname),
      senderNickname: Value(m.senderNickname),
      senderAvatarUrl: Value(m.senderAvatarUrl),
      status: Value(m.status.name),
      readByJson: Value(
        m.readBy != null ? jsonEncode(m.readBy!.map((e) =>
            e.toJson()).toList()) : null,
      ),
    );
  }
}