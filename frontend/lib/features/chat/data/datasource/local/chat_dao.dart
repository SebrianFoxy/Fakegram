import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../core/database/app_database.dart';
import '../../../domain/entities/chat_user_entity.dart';
import '../../../domain/entities/direct_chat_entity.dart';
import '../../../domain/entities/last_message_entity.dart';

part 'chat_dao.g.dart';

@riverpod
ChatDao chatDao(Ref ref) => ChatDao(ref.watch(appDatabaseProvider));

class ChatDao {
  ChatDao(this._db);

  final AppDatabase _db;

  Future<List<DirectChatEntity>> getAllChats() async {
    final rows = await (_db.select(_db.chats)
      ..where((t) => t.isDeleted.equals(false))
      ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .get();

    return rows.map(_toEntity).toList();
  }

  Future<DirectChatEntity?> getChatById(String chatId) async {
    final row = await (_db.select(_db.chats)
      ..where((t) => t.id.equals(chatId) & t.isDeleted.equals(false)))
        .getSingleOrNull();

    return row == null ? null : _toEntity(row);
  }

  Future<void> syncFromServer(List<DirectChatEntity> serverChats) async {
    await _db.transaction(() async {
      final serverIds = serverChats.map((c) => c.id).toSet();

      final existingServerChats = await (_db.select(_db.chats)
        ..where((t) => t.source.equals('server')))
          .get();

      for (final existing in existingServerChats) {
        if (!serverIds.contains(existing.id)) {
          await (_db.update(_db.chats)
            ..where((t) => t.id.equals(existing.id)))
              .write(const ChatsCompanion(isDeleted: Value(true)));
        }
      }

      for (final chat in serverChats) {
        await upsertServerChat(chat);
      }

      await (_db.delete(_db.chats)
        ..where((t) =>
        t.source.equals('server') & t.isDeleted.equals(true)))
          .go();
    });
  }

  Future<void> upsertServerChat(DirectChatEntity chat) =>
      _upsertChat(chat, source: 'server');

  Future<void> upsertP2PChat(DirectChatEntity chat) =>
      _upsertChat(chat, source: 'p2p');

  Future<void> _upsertChat(DirectChatEntity chat, {required String source}) async {
    final other = chat.otherUser;

    await _db.into(_db.chats).insertOnConflictUpdate(
      ChatsCompanion(
        id: Value(chat.id),
        chatType: Value(chat.chatType),
        title: Value(chat.title),
        avatarUrl: Value(chat.avatarUrl),
        remotePeerId: Value(chat.remotePeerId),
        otherUserId: Value(other?.id),
        otherUserName: Value(other?.name),
        otherUserSurname: Value(other?.surname),
        otherUserNickname: Value(other?.nickname),
        otherUserEmail: Value(other?.email),
        otherUserApproved: Value(other?.approved),
        otherUserBio: Value(other?.bio),
        otherUserAvatarUrl: Value(other?.avatarUrl),
        otherUserIsOnline: Value(other?.isOnline),
        otherUserLastSeen: Value(other?.lastSeen),
        lastMessageId: Value(chat.lastMessage?.id),
        lastMessageText: Value(chat.lastMessage?.messageText),
        lastMessageType: Value(chat.lastMessage?.messageType),
        lastMessageSenderId: Value(chat.lastMessage?.senderId),
        lastMessageCreatedAt: Value(chat.lastMessage?.createdAt),
        unreadCount: Value(chat.unreadCount),
        isDeleted: const Value(false),
        createdAt: Value(chat.createdAt ?? DateTime.now()),
        updatedAt: Value(chat.updatedAt ?? DateTime.now()),
        source: Value(source),
      ),
    );
  }

  Future<void> deleteChat(String chatId) async {
    await _db.transaction(() async {
      await (_db.delete(_db.chats)..where((t) => t.id.equals(chatId))).go();
      await (_db.delete(_db.messages)..where((t) => t.chatId.equals(chatId)))
          .go();
    });
  }

  Future<void> updateLastMessage(String chatId, LastMessageEntity message,) async {
    final existing = await (_db.select(_db.chats)
      ..where((t) => t.id.equals(chatId))).getSingleOrNull();

    if (existing == null) return;

    await (_db.update(_db.chats)..where((t) => t.id.equals(chatId))).write(
      ChatsCompanion(
        lastMessageId: Value(message.id),
        lastMessageText: Value(message.messageText),
        lastMessageType: Value(message.messageType),
        lastMessageSenderId: Value(message.senderId),
        lastMessageCreatedAt: Value(message.createdAt),
        updatedAt: Value(message.createdAt),
      ),
    );
  }

  Future<void> updateUnreadCount(String chatId, int unreadCount) async {
    await (_db.update(_db.chats)..where((t) => t.id.equals(chatId))).write(
      ChatsCompanion(unreadCount: Value(unreadCount)),
    );
  }

  Future<void> updateOtherUserInAllChats(ChatUserEntity user) async {
    await (_db.update(_db.chats)..where((t) => t.otherUserId.equals(user.id))).write(
      ChatsCompanion(
        otherUserName: Value(user.name),
        otherUserSurname: Value(user.surname),
        otherUserNickname: Value(user.nickname),
        otherUserEmail: Value(user.email),
        otherUserApproved: Value(user.approved),
        otherUserBio: Value(user.bio),
        otherUserAvatarUrl: Value(user.avatarUrl),
        otherUserIsOnline: Value(user.isOnline),
        otherUserLastSeen: Value(user.lastSeen),
      ),
    );
  }

  DirectChatEntity _toEntity(Chat row) {
    final otherUser = row.otherUserId != null
        ? ChatUserEntity(
      id: row.otherUserId!,
      name: row.otherUserName ?? '',
      surname: row.otherUserSurname ?? '',
      nickname: row.otherUserNickname ?? '',
      email: row.otherUserEmail ?? '',
      approved: row.otherUserApproved ?? false,
      bio: row.otherUserBio,
      avatarUrl: row.otherUserAvatarUrl,
      isOnline: row.otherUserIsOnline ?? false,
      lastSeen: row.otherUserLastSeen,
    ) : null;

    final lastMessage = row.lastMessageId != null
        ? LastMessageEntity(
      id: row.lastMessageId!,
      chatId: row.id,
      senderId: row.lastMessageSenderId ?? '',
      messageText: row.lastMessageText ?? '',
      messageType: row.lastMessageType ?? 'text',
      isEdited: false,
      isDeleted: false,
      createdAt: row.lastMessageCreatedAt ?? DateTime.now(),
    ) : null;

    return DirectChatEntity(
      id: row.id,
      chatType: row.chatType,
      title: row.title,
      avatarUrl: row.avatarUrl,
      remotePeerId: row.remotePeerId,
      otherUser: otherUser,
      lastMessage: lastMessage,
      unreadCount: row.unreadCount,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }
}