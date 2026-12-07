import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../di/service_locator.dart';
import 'connection/connection.dart';

part 'app_database.g.dart';

@TableIndex(name: 'idx_chats_updated_at', columns: {#updatedAt})
@TableIndex(name: 'idx_chats_source', columns: {#source})
class Chats extends Table {
  TextColumn get id => text()();
  TextColumn get chatType => text()();
  TextColumn get title => text().withDefault(const Constant(''))();
  TextColumn get avatarUrl => text().nullable()();

  TextColumn get remotePeerId => text().nullable()();

  TextColumn get otherUserId => text().nullable()();
  TextColumn get otherUserName => text().nullable()();
  TextColumn get otherUserSurname => text().nullable()();
  TextColumn get otherUserNickname => text().nullable()();
  TextColumn get otherUserEmail => text().nullable()();
  BoolColumn get otherUserApproved => boolean().nullable()();
  TextColumn get otherUserBio => text().nullable()();
  TextColumn get otherUserAvatarUrl => text().nullable()();
  BoolColumn get otherUserIsOnline => boolean().nullable()();
  DateTimeColumn get otherUserLastSeen => dateTime().nullable()();

  TextColumn get lastMessageId => text().nullable()();
  TextColumn get lastMessageText => text().nullable()();
  TextColumn get lastMessageType => text().nullable()();
  TextColumn get lastMessageSenderId => text().nullable()();
  DateTimeColumn get lastMessageCreatedAt => dateTime().nullable()();

  IntColumn get unreadCount => integer().withDefault(const Constant(0))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  TextColumn get source => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@TableIndex(name: 'idx_messages_chat_created', columns: {#chatId, #createdAt})
@TableIndex(name: 'idx_messages_sender', columns: {#senderId})
@TableIndex(name: 'idx_messages_reply', columns: {#replyToMessageId})
class Messages extends Table {
  TextColumn get id => text()();
  TextColumn get chatId => text()();
  TextColumn get senderId => text()();
  TextColumn get messageText => text()();
  TextColumn get messageType => text().withDefault(const Constant('text'))();
  TextColumn get replyToMessageId => text().nullable()();
  BoolColumn get isEdited => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  BoolColumn get isRead => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get readAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get senderName => text().withDefault(const Constant(''))();
  TextColumn get senderSurname => text().withDefault(const Constant(''))();
  TextColumn get senderNickname => text().withDefault(const Constant(''))();
  TextColumn get senderAvatarUrl => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('none'))();
  TextColumn get readByJson => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Chats, Messages])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
  );
}

@riverpod
AppDatabase appDatabase(Ref ref) {
  return getIt<AppDatabase>();
}