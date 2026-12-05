// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ChatsTable extends Chats with TableInfo<$ChatsTable, Chat> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _chatTypeMeta =
      const VerificationMeta('chatType');
  @override
  late final GeneratedColumn<String> chatType = GeneratedColumn<String>(
      'chat_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _avatarUrlMeta =
      const VerificationMeta('avatarUrl');
  @override
  late final GeneratedColumn<String> avatarUrl = GeneratedColumn<String>(
      'avatar_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _remotePeerIdMeta =
      const VerificationMeta('remotePeerId');
  @override
  late final GeneratedColumn<String> remotePeerId = GeneratedColumn<String>(
      'remote_peer_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _otherUserIdMeta =
      const VerificationMeta('otherUserId');
  @override
  late final GeneratedColumn<String> otherUserId = GeneratedColumn<String>(
      'other_user_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _otherUserNameMeta =
      const VerificationMeta('otherUserName');
  @override
  late final GeneratedColumn<String> otherUserName = GeneratedColumn<String>(
      'other_user_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _otherUserSurnameMeta =
      const VerificationMeta('otherUserSurname');
  @override
  late final GeneratedColumn<String> otherUserSurname = GeneratedColumn<String>(
      'other_user_surname', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _otherUserNicknameMeta =
      const VerificationMeta('otherUserNickname');
  @override
  late final GeneratedColumn<String> otherUserNickname =
      GeneratedColumn<String>('other_user_nickname', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _otherUserEmailMeta =
      const VerificationMeta('otherUserEmail');
  @override
  late final GeneratedColumn<String> otherUserEmail = GeneratedColumn<String>(
      'other_user_email', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _otherUserApprovedMeta =
      const VerificationMeta('otherUserApproved');
  @override
  late final GeneratedColumn<bool> otherUserApproved = GeneratedColumn<bool>(
      'other_user_approved', aliasedName, true,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("other_user_approved" IN (0, 1))'));
  static const VerificationMeta _otherUserBioMeta =
      const VerificationMeta('otherUserBio');
  @override
  late final GeneratedColumn<String> otherUserBio = GeneratedColumn<String>(
      'other_user_bio', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _otherUserAvatarUrlMeta =
      const VerificationMeta('otherUserAvatarUrl');
  @override
  late final GeneratedColumn<String> otherUserAvatarUrl =
      GeneratedColumn<String>('other_user_avatar_url', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _otherUserIsOnlineMeta =
      const VerificationMeta('otherUserIsOnline');
  @override
  late final GeneratedColumn<bool> otherUserIsOnline = GeneratedColumn<bool>(
      'other_user_is_online', aliasedName, true,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("other_user_is_online" IN (0, 1))'));
  static const VerificationMeta _otherUserLastSeenMeta =
      const VerificationMeta('otherUserLastSeen');
  @override
  late final GeneratedColumn<DateTime> otherUserLastSeen =
      GeneratedColumn<DateTime>('other_user_last_seen', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _lastMessageIdMeta =
      const VerificationMeta('lastMessageId');
  @override
  late final GeneratedColumn<String> lastMessageId = GeneratedColumn<String>(
      'last_message_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastMessageTextMeta =
      const VerificationMeta('lastMessageText');
  @override
  late final GeneratedColumn<String> lastMessageText = GeneratedColumn<String>(
      'last_message_text', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastMessageTypeMeta =
      const VerificationMeta('lastMessageType');
  @override
  late final GeneratedColumn<String> lastMessageType = GeneratedColumn<String>(
      'last_message_type', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastMessageSenderIdMeta =
      const VerificationMeta('lastMessageSenderId');
  @override
  late final GeneratedColumn<String> lastMessageSenderId =
      GeneratedColumn<String>('last_message_sender_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastMessageCreatedAtMeta =
      const VerificationMeta('lastMessageCreatedAt');
  @override
  late final GeneratedColumn<DateTime> lastMessageCreatedAt =
      GeneratedColumn<DateTime>('last_message_created_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _unreadCountMeta =
      const VerificationMeta('unreadCount');
  @override
  late final GeneratedColumn<int> unreadCount = GeneratedColumn<int>(
      'unread_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _isDeletedMeta =
      const VerificationMeta('isDeleted');
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
      'is_deleted', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_deleted" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
      'source', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        chatType,
        title,
        avatarUrl,
        remotePeerId,
        otherUserId,
        otherUserName,
        otherUserSurname,
        otherUserNickname,
        otherUserEmail,
        otherUserApproved,
        otherUserBio,
        otherUserAvatarUrl,
        otherUserIsOnline,
        otherUserLastSeen,
        lastMessageId,
        lastMessageText,
        lastMessageType,
        lastMessageSenderId,
        lastMessageCreatedAt,
        unreadCount,
        isDeleted,
        createdAt,
        updatedAt,
        source
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chats';
  @override
  VerificationContext validateIntegrity(Insertable<Chat> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('chat_type')) {
      context.handle(_chatTypeMeta,
          chatType.isAcceptableOrUnknown(data['chat_type']!, _chatTypeMeta));
    } else if (isInserting) {
      context.missing(_chatTypeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    }
    if (data.containsKey('avatar_url')) {
      context.handle(_avatarUrlMeta,
          avatarUrl.isAcceptableOrUnknown(data['avatar_url']!, _avatarUrlMeta));
    }
    if (data.containsKey('remote_peer_id')) {
      context.handle(
          _remotePeerIdMeta,
          remotePeerId.isAcceptableOrUnknown(
              data['remote_peer_id']!, _remotePeerIdMeta));
    }
    if (data.containsKey('other_user_id')) {
      context.handle(
          _otherUserIdMeta,
          otherUserId.isAcceptableOrUnknown(
              data['other_user_id']!, _otherUserIdMeta));
    }
    if (data.containsKey('other_user_name')) {
      context.handle(
          _otherUserNameMeta,
          otherUserName.isAcceptableOrUnknown(
              data['other_user_name']!, _otherUserNameMeta));
    }
    if (data.containsKey('other_user_surname')) {
      context.handle(
          _otherUserSurnameMeta,
          otherUserSurname.isAcceptableOrUnknown(
              data['other_user_surname']!, _otherUserSurnameMeta));
    }
    if (data.containsKey('other_user_nickname')) {
      context.handle(
          _otherUserNicknameMeta,
          otherUserNickname.isAcceptableOrUnknown(
              data['other_user_nickname']!, _otherUserNicknameMeta));
    }
    if (data.containsKey('other_user_email')) {
      context.handle(
          _otherUserEmailMeta,
          otherUserEmail.isAcceptableOrUnknown(
              data['other_user_email']!, _otherUserEmailMeta));
    }
    if (data.containsKey('other_user_approved')) {
      context.handle(
          _otherUserApprovedMeta,
          otherUserApproved.isAcceptableOrUnknown(
              data['other_user_approved']!, _otherUserApprovedMeta));
    }
    if (data.containsKey('other_user_bio')) {
      context.handle(
          _otherUserBioMeta,
          otherUserBio.isAcceptableOrUnknown(
              data['other_user_bio']!, _otherUserBioMeta));
    }
    if (data.containsKey('other_user_avatar_url')) {
      context.handle(
          _otherUserAvatarUrlMeta,
          otherUserAvatarUrl.isAcceptableOrUnknown(
              data['other_user_avatar_url']!, _otherUserAvatarUrlMeta));
    }
    if (data.containsKey('other_user_is_online')) {
      context.handle(
          _otherUserIsOnlineMeta,
          otherUserIsOnline.isAcceptableOrUnknown(
              data['other_user_is_online']!, _otherUserIsOnlineMeta));
    }
    if (data.containsKey('other_user_last_seen')) {
      context.handle(
          _otherUserLastSeenMeta,
          otherUserLastSeen.isAcceptableOrUnknown(
              data['other_user_last_seen']!, _otherUserLastSeenMeta));
    }
    if (data.containsKey('last_message_id')) {
      context.handle(
          _lastMessageIdMeta,
          lastMessageId.isAcceptableOrUnknown(
              data['last_message_id']!, _lastMessageIdMeta));
    }
    if (data.containsKey('last_message_text')) {
      context.handle(
          _lastMessageTextMeta,
          lastMessageText.isAcceptableOrUnknown(
              data['last_message_text']!, _lastMessageTextMeta));
    }
    if (data.containsKey('last_message_type')) {
      context.handle(
          _lastMessageTypeMeta,
          lastMessageType.isAcceptableOrUnknown(
              data['last_message_type']!, _lastMessageTypeMeta));
    }
    if (data.containsKey('last_message_sender_id')) {
      context.handle(
          _lastMessageSenderIdMeta,
          lastMessageSenderId.isAcceptableOrUnknown(
              data['last_message_sender_id']!, _lastMessageSenderIdMeta));
    }
    if (data.containsKey('last_message_created_at')) {
      context.handle(
          _lastMessageCreatedAtMeta,
          lastMessageCreatedAt.isAcceptableOrUnknown(
              data['last_message_created_at']!, _lastMessageCreatedAtMeta));
    }
    if (data.containsKey('unread_count')) {
      context.handle(
          _unreadCountMeta,
          unreadCount.isAcceptableOrUnknown(
              data['unread_count']!, _unreadCountMeta));
    }
    if (data.containsKey('is_deleted')) {
      context.handle(_isDeletedMeta,
          isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('source')) {
      context.handle(_sourceMeta,
          source.isAcceptableOrUnknown(data['source']!, _sourceMeta));
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Chat map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Chat(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      chatType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}chat_type'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      avatarUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}avatar_url']),
      remotePeerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}remote_peer_id']),
      otherUserId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}other_user_id']),
      otherUserName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}other_user_name']),
      otherUserSurname: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}other_user_surname']),
      otherUserNickname: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}other_user_nickname']),
      otherUserEmail: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}other_user_email']),
      otherUserApproved: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}other_user_approved']),
      otherUserBio: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}other_user_bio']),
      otherUserAvatarUrl: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}other_user_avatar_url']),
      otherUserIsOnline: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}other_user_is_online']),
      otherUserLastSeen: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime,
          data['${effectivePrefix}other_user_last_seen']),
      lastMessageId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_message_id']),
      lastMessageText: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}last_message_text']),
      lastMessageType: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}last_message_type']),
      lastMessageSenderId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}last_message_sender_id']),
      lastMessageCreatedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime,
          data['${effectivePrefix}last_message_created_at']),
      unreadCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}unread_count'])!,
      isDeleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_deleted'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      source: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source'])!,
    );
  }

  @override
  $ChatsTable createAlias(String alias) {
    return $ChatsTable(attachedDatabase, alias);
  }
}

class Chat extends DataClass implements Insertable<Chat> {
  final String id;
  final String chatType;
  final String title;
  final String? avatarUrl;
  final String? remotePeerId;
  final String? otherUserId;
  final String? otherUserName;
  final String? otherUserSurname;
  final String? otherUserNickname;
  final String? otherUserEmail;
  final bool? otherUserApproved;
  final String? otherUserBio;
  final String? otherUserAvatarUrl;
  final bool? otherUserIsOnline;
  final DateTime? otherUserLastSeen;
  final String? lastMessageId;
  final String? lastMessageText;
  final String? lastMessageType;
  final String? lastMessageSenderId;
  final DateTime? lastMessageCreatedAt;
  final int unreadCount;
  final bool isDeleted;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String source;
  const Chat(
      {required this.id,
      required this.chatType,
      required this.title,
      this.avatarUrl,
      this.remotePeerId,
      this.otherUserId,
      this.otherUserName,
      this.otherUserSurname,
      this.otherUserNickname,
      this.otherUserEmail,
      this.otherUserApproved,
      this.otherUserBio,
      this.otherUserAvatarUrl,
      this.otherUserIsOnline,
      this.otherUserLastSeen,
      this.lastMessageId,
      this.lastMessageText,
      this.lastMessageType,
      this.lastMessageSenderId,
      this.lastMessageCreatedAt,
      required this.unreadCount,
      required this.isDeleted,
      required this.createdAt,
      required this.updatedAt,
      required this.source});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['chat_type'] = Variable<String>(chatType);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || avatarUrl != null) {
      map['avatar_url'] = Variable<String>(avatarUrl);
    }
    if (!nullToAbsent || remotePeerId != null) {
      map['remote_peer_id'] = Variable<String>(remotePeerId);
    }
    if (!nullToAbsent || otherUserId != null) {
      map['other_user_id'] = Variable<String>(otherUserId);
    }
    if (!nullToAbsent || otherUserName != null) {
      map['other_user_name'] = Variable<String>(otherUserName);
    }
    if (!nullToAbsent || otherUserSurname != null) {
      map['other_user_surname'] = Variable<String>(otherUserSurname);
    }
    if (!nullToAbsent || otherUserNickname != null) {
      map['other_user_nickname'] = Variable<String>(otherUserNickname);
    }
    if (!nullToAbsent || otherUserEmail != null) {
      map['other_user_email'] = Variable<String>(otherUserEmail);
    }
    if (!nullToAbsent || otherUserApproved != null) {
      map['other_user_approved'] = Variable<bool>(otherUserApproved);
    }
    if (!nullToAbsent || otherUserBio != null) {
      map['other_user_bio'] = Variable<String>(otherUserBio);
    }
    if (!nullToAbsent || otherUserAvatarUrl != null) {
      map['other_user_avatar_url'] = Variable<String>(otherUserAvatarUrl);
    }
    if (!nullToAbsent || otherUserIsOnline != null) {
      map['other_user_is_online'] = Variable<bool>(otherUserIsOnline);
    }
    if (!nullToAbsent || otherUserLastSeen != null) {
      map['other_user_last_seen'] = Variable<DateTime>(otherUserLastSeen);
    }
    if (!nullToAbsent || lastMessageId != null) {
      map['last_message_id'] = Variable<String>(lastMessageId);
    }
    if (!nullToAbsent || lastMessageText != null) {
      map['last_message_text'] = Variable<String>(lastMessageText);
    }
    if (!nullToAbsent || lastMessageType != null) {
      map['last_message_type'] = Variable<String>(lastMessageType);
    }
    if (!nullToAbsent || lastMessageSenderId != null) {
      map['last_message_sender_id'] = Variable<String>(lastMessageSenderId);
    }
    if (!nullToAbsent || lastMessageCreatedAt != null) {
      map['last_message_created_at'] = Variable<DateTime>(lastMessageCreatedAt);
    }
    map['unread_count'] = Variable<int>(unreadCount);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['source'] = Variable<String>(source);
    return map;
  }

  ChatsCompanion toCompanion(bool nullToAbsent) {
    return ChatsCompanion(
      id: Value(id),
      chatType: Value(chatType),
      title: Value(title),
      avatarUrl: avatarUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarUrl),
      remotePeerId: remotePeerId == null && nullToAbsent
          ? const Value.absent()
          : Value(remotePeerId),
      otherUserId: otherUserId == null && nullToAbsent
          ? const Value.absent()
          : Value(otherUserId),
      otherUserName: otherUserName == null && nullToAbsent
          ? const Value.absent()
          : Value(otherUserName),
      otherUserSurname: otherUserSurname == null && nullToAbsent
          ? const Value.absent()
          : Value(otherUserSurname),
      otherUserNickname: otherUserNickname == null && nullToAbsent
          ? const Value.absent()
          : Value(otherUserNickname),
      otherUserEmail: otherUserEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(otherUserEmail),
      otherUserApproved: otherUserApproved == null && nullToAbsent
          ? const Value.absent()
          : Value(otherUserApproved),
      otherUserBio: otherUserBio == null && nullToAbsent
          ? const Value.absent()
          : Value(otherUserBio),
      otherUserAvatarUrl: otherUserAvatarUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(otherUserAvatarUrl),
      otherUserIsOnline: otherUserIsOnline == null && nullToAbsent
          ? const Value.absent()
          : Value(otherUserIsOnline),
      otherUserLastSeen: otherUserLastSeen == null && nullToAbsent
          ? const Value.absent()
          : Value(otherUserLastSeen),
      lastMessageId: lastMessageId == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMessageId),
      lastMessageText: lastMessageText == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMessageText),
      lastMessageType: lastMessageType == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMessageType),
      lastMessageSenderId: lastMessageSenderId == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMessageSenderId),
      lastMessageCreatedAt: lastMessageCreatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMessageCreatedAt),
      unreadCount: Value(unreadCount),
      isDeleted: Value(isDeleted),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      source: Value(source),
    );
  }

  factory Chat.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Chat(
      id: serializer.fromJson<String>(json['id']),
      chatType: serializer.fromJson<String>(json['chatType']),
      title: serializer.fromJson<String>(json['title']),
      avatarUrl: serializer.fromJson<String?>(json['avatarUrl']),
      remotePeerId: serializer.fromJson<String?>(json['remotePeerId']),
      otherUserId: serializer.fromJson<String?>(json['otherUserId']),
      otherUserName: serializer.fromJson<String?>(json['otherUserName']),
      otherUserSurname: serializer.fromJson<String?>(json['otherUserSurname']),
      otherUserNickname:
          serializer.fromJson<String?>(json['otherUserNickname']),
      otherUserEmail: serializer.fromJson<String?>(json['otherUserEmail']),
      otherUserApproved: serializer.fromJson<bool?>(json['otherUserApproved']),
      otherUserBio: serializer.fromJson<String?>(json['otherUserBio']),
      otherUserAvatarUrl:
          serializer.fromJson<String?>(json['otherUserAvatarUrl']),
      otherUserIsOnline: serializer.fromJson<bool?>(json['otherUserIsOnline']),
      otherUserLastSeen:
          serializer.fromJson<DateTime?>(json['otherUserLastSeen']),
      lastMessageId: serializer.fromJson<String?>(json['lastMessageId']),
      lastMessageText: serializer.fromJson<String?>(json['lastMessageText']),
      lastMessageType: serializer.fromJson<String?>(json['lastMessageType']),
      lastMessageSenderId:
          serializer.fromJson<String?>(json['lastMessageSenderId']),
      lastMessageCreatedAt:
          serializer.fromJson<DateTime?>(json['lastMessageCreatedAt']),
      unreadCount: serializer.fromJson<int>(json['unreadCount']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      source: serializer.fromJson<String>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'chatType': serializer.toJson<String>(chatType),
      'title': serializer.toJson<String>(title),
      'avatarUrl': serializer.toJson<String?>(avatarUrl),
      'remotePeerId': serializer.toJson<String?>(remotePeerId),
      'otherUserId': serializer.toJson<String?>(otherUserId),
      'otherUserName': serializer.toJson<String?>(otherUserName),
      'otherUserSurname': serializer.toJson<String?>(otherUserSurname),
      'otherUserNickname': serializer.toJson<String?>(otherUserNickname),
      'otherUserEmail': serializer.toJson<String?>(otherUserEmail),
      'otherUserApproved': serializer.toJson<bool?>(otherUserApproved),
      'otherUserBio': serializer.toJson<String?>(otherUserBio),
      'otherUserAvatarUrl': serializer.toJson<String?>(otherUserAvatarUrl),
      'otherUserIsOnline': serializer.toJson<bool?>(otherUserIsOnline),
      'otherUserLastSeen': serializer.toJson<DateTime?>(otherUserLastSeen),
      'lastMessageId': serializer.toJson<String?>(lastMessageId),
      'lastMessageText': serializer.toJson<String?>(lastMessageText),
      'lastMessageType': serializer.toJson<String?>(lastMessageType),
      'lastMessageSenderId': serializer.toJson<String?>(lastMessageSenderId),
      'lastMessageCreatedAt':
          serializer.toJson<DateTime?>(lastMessageCreatedAt),
      'unreadCount': serializer.toJson<int>(unreadCount),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'source': serializer.toJson<String>(source),
    };
  }

  Chat copyWith(
          {String? id,
          String? chatType,
          String? title,
          Value<String?> avatarUrl = const Value.absent(),
          Value<String?> remotePeerId = const Value.absent(),
          Value<String?> otherUserId = const Value.absent(),
          Value<String?> otherUserName = const Value.absent(),
          Value<String?> otherUserSurname = const Value.absent(),
          Value<String?> otherUserNickname = const Value.absent(),
          Value<String?> otherUserEmail = const Value.absent(),
          Value<bool?> otherUserApproved = const Value.absent(),
          Value<String?> otherUserBio = const Value.absent(),
          Value<String?> otherUserAvatarUrl = const Value.absent(),
          Value<bool?> otherUserIsOnline = const Value.absent(),
          Value<DateTime?> otherUserLastSeen = const Value.absent(),
          Value<String?> lastMessageId = const Value.absent(),
          Value<String?> lastMessageText = const Value.absent(),
          Value<String?> lastMessageType = const Value.absent(),
          Value<String?> lastMessageSenderId = const Value.absent(),
          Value<DateTime?> lastMessageCreatedAt = const Value.absent(),
          int? unreadCount,
          bool? isDeleted,
          DateTime? createdAt,
          DateTime? updatedAt,
          String? source}) =>
      Chat(
        id: id ?? this.id,
        chatType: chatType ?? this.chatType,
        title: title ?? this.title,
        avatarUrl: avatarUrl.present ? avatarUrl.value : this.avatarUrl,
        remotePeerId:
            remotePeerId.present ? remotePeerId.value : this.remotePeerId,
        otherUserId: otherUserId.present ? otherUserId.value : this.otherUserId,
        otherUserName:
            otherUserName.present ? otherUserName.value : this.otherUserName,
        otherUserSurname: otherUserSurname.present
            ? otherUserSurname.value
            : this.otherUserSurname,
        otherUserNickname: otherUserNickname.present
            ? otherUserNickname.value
            : this.otherUserNickname,
        otherUserEmail:
            otherUserEmail.present ? otherUserEmail.value : this.otherUserEmail,
        otherUserApproved: otherUserApproved.present
            ? otherUserApproved.value
            : this.otherUserApproved,
        otherUserBio:
            otherUserBio.present ? otherUserBio.value : this.otherUserBio,
        otherUserAvatarUrl: otherUserAvatarUrl.present
            ? otherUserAvatarUrl.value
            : this.otherUserAvatarUrl,
        otherUserIsOnline: otherUserIsOnline.present
            ? otherUserIsOnline.value
            : this.otherUserIsOnline,
        otherUserLastSeen: otherUserLastSeen.present
            ? otherUserLastSeen.value
            : this.otherUserLastSeen,
        lastMessageId:
            lastMessageId.present ? lastMessageId.value : this.lastMessageId,
        lastMessageText: lastMessageText.present
            ? lastMessageText.value
            : this.lastMessageText,
        lastMessageType: lastMessageType.present
            ? lastMessageType.value
            : this.lastMessageType,
        lastMessageSenderId: lastMessageSenderId.present
            ? lastMessageSenderId.value
            : this.lastMessageSenderId,
        lastMessageCreatedAt: lastMessageCreatedAt.present
            ? lastMessageCreatedAt.value
            : this.lastMessageCreatedAt,
        unreadCount: unreadCount ?? this.unreadCount,
        isDeleted: isDeleted ?? this.isDeleted,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        source: source ?? this.source,
      );
  Chat copyWithCompanion(ChatsCompanion data) {
    return Chat(
      id: data.id.present ? data.id.value : this.id,
      chatType: data.chatType.present ? data.chatType.value : this.chatType,
      title: data.title.present ? data.title.value : this.title,
      avatarUrl: data.avatarUrl.present ? data.avatarUrl.value : this.avatarUrl,
      remotePeerId: data.remotePeerId.present
          ? data.remotePeerId.value
          : this.remotePeerId,
      otherUserId:
          data.otherUserId.present ? data.otherUserId.value : this.otherUserId,
      otherUserName: data.otherUserName.present
          ? data.otherUserName.value
          : this.otherUserName,
      otherUserSurname: data.otherUserSurname.present
          ? data.otherUserSurname.value
          : this.otherUserSurname,
      otherUserNickname: data.otherUserNickname.present
          ? data.otherUserNickname.value
          : this.otherUserNickname,
      otherUserEmail: data.otherUserEmail.present
          ? data.otherUserEmail.value
          : this.otherUserEmail,
      otherUserApproved: data.otherUserApproved.present
          ? data.otherUserApproved.value
          : this.otherUserApproved,
      otherUserBio: data.otherUserBio.present
          ? data.otherUserBio.value
          : this.otherUserBio,
      otherUserAvatarUrl: data.otherUserAvatarUrl.present
          ? data.otherUserAvatarUrl.value
          : this.otherUserAvatarUrl,
      otherUserIsOnline: data.otherUserIsOnline.present
          ? data.otherUserIsOnline.value
          : this.otherUserIsOnline,
      otherUserLastSeen: data.otherUserLastSeen.present
          ? data.otherUserLastSeen.value
          : this.otherUserLastSeen,
      lastMessageId: data.lastMessageId.present
          ? data.lastMessageId.value
          : this.lastMessageId,
      lastMessageText: data.lastMessageText.present
          ? data.lastMessageText.value
          : this.lastMessageText,
      lastMessageType: data.lastMessageType.present
          ? data.lastMessageType.value
          : this.lastMessageType,
      lastMessageSenderId: data.lastMessageSenderId.present
          ? data.lastMessageSenderId.value
          : this.lastMessageSenderId,
      lastMessageCreatedAt: data.lastMessageCreatedAt.present
          ? data.lastMessageCreatedAt.value
          : this.lastMessageCreatedAt,
      unreadCount:
          data.unreadCount.present ? data.unreadCount.value : this.unreadCount,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Chat(')
          ..write('id: $id, ')
          ..write('chatType: $chatType, ')
          ..write('title: $title, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('remotePeerId: $remotePeerId, ')
          ..write('otherUserId: $otherUserId, ')
          ..write('otherUserName: $otherUserName, ')
          ..write('otherUserSurname: $otherUserSurname, ')
          ..write('otherUserNickname: $otherUserNickname, ')
          ..write('otherUserEmail: $otherUserEmail, ')
          ..write('otherUserApproved: $otherUserApproved, ')
          ..write('otherUserBio: $otherUserBio, ')
          ..write('otherUserAvatarUrl: $otherUserAvatarUrl, ')
          ..write('otherUserIsOnline: $otherUserIsOnline, ')
          ..write('otherUserLastSeen: $otherUserLastSeen, ')
          ..write('lastMessageId: $lastMessageId, ')
          ..write('lastMessageText: $lastMessageText, ')
          ..write('lastMessageType: $lastMessageType, ')
          ..write('lastMessageSenderId: $lastMessageSenderId, ')
          ..write('lastMessageCreatedAt: $lastMessageCreatedAt, ')
          ..write('unreadCount: $unreadCount, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        chatType,
        title,
        avatarUrl,
        remotePeerId,
        otherUserId,
        otherUserName,
        otherUserSurname,
        otherUserNickname,
        otherUserEmail,
        otherUserApproved,
        otherUserBio,
        otherUserAvatarUrl,
        otherUserIsOnline,
        otherUserLastSeen,
        lastMessageId,
        lastMessageText,
        lastMessageType,
        lastMessageSenderId,
        lastMessageCreatedAt,
        unreadCount,
        isDeleted,
        createdAt,
        updatedAt,
        source
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Chat &&
          other.id == this.id &&
          other.chatType == this.chatType &&
          other.title == this.title &&
          other.avatarUrl == this.avatarUrl &&
          other.remotePeerId == this.remotePeerId &&
          other.otherUserId == this.otherUserId &&
          other.otherUserName == this.otherUserName &&
          other.otherUserSurname == this.otherUserSurname &&
          other.otherUserNickname == this.otherUserNickname &&
          other.otherUserEmail == this.otherUserEmail &&
          other.otherUserApproved == this.otherUserApproved &&
          other.otherUserBio == this.otherUserBio &&
          other.otherUserAvatarUrl == this.otherUserAvatarUrl &&
          other.otherUserIsOnline == this.otherUserIsOnline &&
          other.otherUserLastSeen == this.otherUserLastSeen &&
          other.lastMessageId == this.lastMessageId &&
          other.lastMessageText == this.lastMessageText &&
          other.lastMessageType == this.lastMessageType &&
          other.lastMessageSenderId == this.lastMessageSenderId &&
          other.lastMessageCreatedAt == this.lastMessageCreatedAt &&
          other.unreadCount == this.unreadCount &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.source == this.source);
}

class ChatsCompanion extends UpdateCompanion<Chat> {
  final Value<String> id;
  final Value<String> chatType;
  final Value<String> title;
  final Value<String?> avatarUrl;
  final Value<String?> remotePeerId;
  final Value<String?> otherUserId;
  final Value<String?> otherUserName;
  final Value<String?> otherUserSurname;
  final Value<String?> otherUserNickname;
  final Value<String?> otherUserEmail;
  final Value<bool?> otherUserApproved;
  final Value<String?> otherUserBio;
  final Value<String?> otherUserAvatarUrl;
  final Value<bool?> otherUserIsOnline;
  final Value<DateTime?> otherUserLastSeen;
  final Value<String?> lastMessageId;
  final Value<String?> lastMessageText;
  final Value<String?> lastMessageType;
  final Value<String?> lastMessageSenderId;
  final Value<DateTime?> lastMessageCreatedAt;
  final Value<int> unreadCount;
  final Value<bool> isDeleted;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> source;
  final Value<int> rowid;
  const ChatsCompanion({
    this.id = const Value.absent(),
    this.chatType = const Value.absent(),
    this.title = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    this.remotePeerId = const Value.absent(),
    this.otherUserId = const Value.absent(),
    this.otherUserName = const Value.absent(),
    this.otherUserSurname = const Value.absent(),
    this.otherUserNickname = const Value.absent(),
    this.otherUserEmail = const Value.absent(),
    this.otherUserApproved = const Value.absent(),
    this.otherUserBio = const Value.absent(),
    this.otherUserAvatarUrl = const Value.absent(),
    this.otherUserIsOnline = const Value.absent(),
    this.otherUserLastSeen = const Value.absent(),
    this.lastMessageId = const Value.absent(),
    this.lastMessageText = const Value.absent(),
    this.lastMessageType = const Value.absent(),
    this.lastMessageSenderId = const Value.absent(),
    this.lastMessageCreatedAt = const Value.absent(),
    this.unreadCount = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChatsCompanion.insert({
    required String id,
    required String chatType,
    this.title = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    this.remotePeerId = const Value.absent(),
    this.otherUserId = const Value.absent(),
    this.otherUserName = const Value.absent(),
    this.otherUserSurname = const Value.absent(),
    this.otherUserNickname = const Value.absent(),
    this.otherUserEmail = const Value.absent(),
    this.otherUserApproved = const Value.absent(),
    this.otherUserBio = const Value.absent(),
    this.otherUserAvatarUrl = const Value.absent(),
    this.otherUserIsOnline = const Value.absent(),
    this.otherUserLastSeen = const Value.absent(),
    this.lastMessageId = const Value.absent(),
    this.lastMessageText = const Value.absent(),
    this.lastMessageType = const Value.absent(),
    this.lastMessageSenderId = const Value.absent(),
    this.lastMessageCreatedAt = const Value.absent(),
    this.unreadCount = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    required String source,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        chatType = Value(chatType),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt),
        source = Value(source);
  static Insertable<Chat> custom({
    Expression<String>? id,
    Expression<String>? chatType,
    Expression<String>? title,
    Expression<String>? avatarUrl,
    Expression<String>? remotePeerId,
    Expression<String>? otherUserId,
    Expression<String>? otherUserName,
    Expression<String>? otherUserSurname,
    Expression<String>? otherUserNickname,
    Expression<String>? otherUserEmail,
    Expression<bool>? otherUserApproved,
    Expression<String>? otherUserBio,
    Expression<String>? otherUserAvatarUrl,
    Expression<bool>? otherUserIsOnline,
    Expression<DateTime>? otherUserLastSeen,
    Expression<String>? lastMessageId,
    Expression<String>? lastMessageText,
    Expression<String>? lastMessageType,
    Expression<String>? lastMessageSenderId,
    Expression<DateTime>? lastMessageCreatedAt,
    Expression<int>? unreadCount,
    Expression<bool>? isDeleted,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? source,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (chatType != null) 'chat_type': chatType,
      if (title != null) 'title': title,
      if (avatarUrl != null) 'avatar_url': avatarUrl,
      if (remotePeerId != null) 'remote_peer_id': remotePeerId,
      if (otherUserId != null) 'other_user_id': otherUserId,
      if (otherUserName != null) 'other_user_name': otherUserName,
      if (otherUserSurname != null) 'other_user_surname': otherUserSurname,
      if (otherUserNickname != null) 'other_user_nickname': otherUserNickname,
      if (otherUserEmail != null) 'other_user_email': otherUserEmail,
      if (otherUserApproved != null) 'other_user_approved': otherUserApproved,
      if (otherUserBio != null) 'other_user_bio': otherUserBio,
      if (otherUserAvatarUrl != null)
        'other_user_avatar_url': otherUserAvatarUrl,
      if (otherUserIsOnline != null) 'other_user_is_online': otherUserIsOnline,
      if (otherUserLastSeen != null) 'other_user_last_seen': otherUserLastSeen,
      if (lastMessageId != null) 'last_message_id': lastMessageId,
      if (lastMessageText != null) 'last_message_text': lastMessageText,
      if (lastMessageType != null) 'last_message_type': lastMessageType,
      if (lastMessageSenderId != null)
        'last_message_sender_id': lastMessageSenderId,
      if (lastMessageCreatedAt != null)
        'last_message_created_at': lastMessageCreatedAt,
      if (unreadCount != null) 'unread_count': unreadCount,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (source != null) 'source': source,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChatsCompanion copyWith(
      {Value<String>? id,
      Value<String>? chatType,
      Value<String>? title,
      Value<String?>? avatarUrl,
      Value<String?>? remotePeerId,
      Value<String?>? otherUserId,
      Value<String?>? otherUserName,
      Value<String?>? otherUserSurname,
      Value<String?>? otherUserNickname,
      Value<String?>? otherUserEmail,
      Value<bool?>? otherUserApproved,
      Value<String?>? otherUserBio,
      Value<String?>? otherUserAvatarUrl,
      Value<bool?>? otherUserIsOnline,
      Value<DateTime?>? otherUserLastSeen,
      Value<String?>? lastMessageId,
      Value<String?>? lastMessageText,
      Value<String?>? lastMessageType,
      Value<String?>? lastMessageSenderId,
      Value<DateTime?>? lastMessageCreatedAt,
      Value<int>? unreadCount,
      Value<bool>? isDeleted,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<String>? source,
      Value<int>? rowid}) {
    return ChatsCompanion(
      id: id ?? this.id,
      chatType: chatType ?? this.chatType,
      title: title ?? this.title,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      remotePeerId: remotePeerId ?? this.remotePeerId,
      otherUserId: otherUserId ?? this.otherUserId,
      otherUserName: otherUserName ?? this.otherUserName,
      otherUserSurname: otherUserSurname ?? this.otherUserSurname,
      otherUserNickname: otherUserNickname ?? this.otherUserNickname,
      otherUserEmail: otherUserEmail ?? this.otherUserEmail,
      otherUserApproved: otherUserApproved ?? this.otherUserApproved,
      otherUserBio: otherUserBio ?? this.otherUserBio,
      otherUserAvatarUrl: otherUserAvatarUrl ?? this.otherUserAvatarUrl,
      otherUserIsOnline: otherUserIsOnline ?? this.otherUserIsOnline,
      otherUserLastSeen: otherUserLastSeen ?? this.otherUserLastSeen,
      lastMessageId: lastMessageId ?? this.lastMessageId,
      lastMessageText: lastMessageText ?? this.lastMessageText,
      lastMessageType: lastMessageType ?? this.lastMessageType,
      lastMessageSenderId: lastMessageSenderId ?? this.lastMessageSenderId,
      lastMessageCreatedAt: lastMessageCreatedAt ?? this.lastMessageCreatedAt,
      unreadCount: unreadCount ?? this.unreadCount,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      source: source ?? this.source,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (chatType.present) {
      map['chat_type'] = Variable<String>(chatType.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (avatarUrl.present) {
      map['avatar_url'] = Variable<String>(avatarUrl.value);
    }
    if (remotePeerId.present) {
      map['remote_peer_id'] = Variable<String>(remotePeerId.value);
    }
    if (otherUserId.present) {
      map['other_user_id'] = Variable<String>(otherUserId.value);
    }
    if (otherUserName.present) {
      map['other_user_name'] = Variable<String>(otherUserName.value);
    }
    if (otherUserSurname.present) {
      map['other_user_surname'] = Variable<String>(otherUserSurname.value);
    }
    if (otherUserNickname.present) {
      map['other_user_nickname'] = Variable<String>(otherUserNickname.value);
    }
    if (otherUserEmail.present) {
      map['other_user_email'] = Variable<String>(otherUserEmail.value);
    }
    if (otherUserApproved.present) {
      map['other_user_approved'] = Variable<bool>(otherUserApproved.value);
    }
    if (otherUserBio.present) {
      map['other_user_bio'] = Variable<String>(otherUserBio.value);
    }
    if (otherUserAvatarUrl.present) {
      map['other_user_avatar_url'] = Variable<String>(otherUserAvatarUrl.value);
    }
    if (otherUserIsOnline.present) {
      map['other_user_is_online'] = Variable<bool>(otherUserIsOnline.value);
    }
    if (otherUserLastSeen.present) {
      map['other_user_last_seen'] = Variable<DateTime>(otherUserLastSeen.value);
    }
    if (lastMessageId.present) {
      map['last_message_id'] = Variable<String>(lastMessageId.value);
    }
    if (lastMessageText.present) {
      map['last_message_text'] = Variable<String>(lastMessageText.value);
    }
    if (lastMessageType.present) {
      map['last_message_type'] = Variable<String>(lastMessageType.value);
    }
    if (lastMessageSenderId.present) {
      map['last_message_sender_id'] =
          Variable<String>(lastMessageSenderId.value);
    }
    if (lastMessageCreatedAt.present) {
      map['last_message_created_at'] =
          Variable<DateTime>(lastMessageCreatedAt.value);
    }
    if (unreadCount.present) {
      map['unread_count'] = Variable<int>(unreadCount.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatsCompanion(')
          ..write('id: $id, ')
          ..write('chatType: $chatType, ')
          ..write('title: $title, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('remotePeerId: $remotePeerId, ')
          ..write('otherUserId: $otherUserId, ')
          ..write('otherUserName: $otherUserName, ')
          ..write('otherUserSurname: $otherUserSurname, ')
          ..write('otherUserNickname: $otherUserNickname, ')
          ..write('otherUserEmail: $otherUserEmail, ')
          ..write('otherUserApproved: $otherUserApproved, ')
          ..write('otherUserBio: $otherUserBio, ')
          ..write('otherUserAvatarUrl: $otherUserAvatarUrl, ')
          ..write('otherUserIsOnline: $otherUserIsOnline, ')
          ..write('otherUserLastSeen: $otherUserLastSeen, ')
          ..write('lastMessageId: $lastMessageId, ')
          ..write('lastMessageText: $lastMessageText, ')
          ..write('lastMessageType: $lastMessageType, ')
          ..write('lastMessageSenderId: $lastMessageSenderId, ')
          ..write('lastMessageCreatedAt: $lastMessageCreatedAt, ')
          ..write('unreadCount: $unreadCount, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('source: $source, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MessagesTable extends Messages with TableInfo<$MessagesTable, Message> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _chatIdMeta = const VerificationMeta('chatId');
  @override
  late final GeneratedColumn<String> chatId = GeneratedColumn<String>(
      'chat_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _senderIdMeta =
      const VerificationMeta('senderId');
  @override
  late final GeneratedColumn<String> senderId = GeneratedColumn<String>(
      'sender_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _messageTextMeta =
      const VerificationMeta('messageText');
  @override
  late final GeneratedColumn<String> messageText = GeneratedColumn<String>(
      'message_text', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _messageTypeMeta =
      const VerificationMeta('messageType');
  @override
  late final GeneratedColumn<String> messageType = GeneratedColumn<String>(
      'message_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('text'));
  static const VerificationMeta _replyToMessageIdMeta =
      const VerificationMeta('replyToMessageId');
  @override
  late final GeneratedColumn<String> replyToMessageId = GeneratedColumn<String>(
      'reply_to_message_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isEditedMeta =
      const VerificationMeta('isEdited');
  @override
  late final GeneratedColumn<bool> isEdited = GeneratedColumn<bool>(
      'is_edited', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_edited" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isDeletedMeta =
      const VerificationMeta('isDeleted');
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
      'is_deleted', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_deleted" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isReadMeta = const VerificationMeta('isRead');
  @override
  late final GeneratedColumn<bool> isRead = GeneratedColumn<bool>(
      'is_read', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_read" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _readAtMeta = const VerificationMeta('readAt');
  @override
  late final GeneratedColumn<DateTime> readAt = GeneratedColumn<DateTime>(
      'read_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _senderNameMeta =
      const VerificationMeta('senderName');
  @override
  late final GeneratedColumn<String> senderName = GeneratedColumn<String>(
      'sender_name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _senderSurnameMeta =
      const VerificationMeta('senderSurname');
  @override
  late final GeneratedColumn<String> senderSurname = GeneratedColumn<String>(
      'sender_surname', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _senderNicknameMeta =
      const VerificationMeta('senderNickname');
  @override
  late final GeneratedColumn<String> senderNickname = GeneratedColumn<String>(
      'sender_nickname', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _senderAvatarUrlMeta =
      const VerificationMeta('senderAvatarUrl');
  @override
  late final GeneratedColumn<String> senderAvatarUrl = GeneratedColumn<String>(
      'sender_avatar_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('none'));
  static const VerificationMeta _readByJsonMeta =
      const VerificationMeta('readByJson');
  @override
  late final GeneratedColumn<String> readByJson = GeneratedColumn<String>(
      'read_by_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        chatId,
        senderId,
        messageText,
        messageType,
        replyToMessageId,
        isEdited,
        isDeleted,
        isRead,
        createdAt,
        readAt,
        updatedAt,
        senderName,
        senderSurname,
        senderNickname,
        senderAvatarUrl,
        status,
        readByJson
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'messages';
  @override
  VerificationContext validateIntegrity(Insertable<Message> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('chat_id')) {
      context.handle(_chatIdMeta,
          chatId.isAcceptableOrUnknown(data['chat_id']!, _chatIdMeta));
    } else if (isInserting) {
      context.missing(_chatIdMeta);
    }
    if (data.containsKey('sender_id')) {
      context.handle(_senderIdMeta,
          senderId.isAcceptableOrUnknown(data['sender_id']!, _senderIdMeta));
    } else if (isInserting) {
      context.missing(_senderIdMeta);
    }
    if (data.containsKey('message_text')) {
      context.handle(
          _messageTextMeta,
          messageText.isAcceptableOrUnknown(
              data['message_text']!, _messageTextMeta));
    } else if (isInserting) {
      context.missing(_messageTextMeta);
    }
    if (data.containsKey('message_type')) {
      context.handle(
          _messageTypeMeta,
          messageType.isAcceptableOrUnknown(
              data['message_type']!, _messageTypeMeta));
    }
    if (data.containsKey('reply_to_message_id')) {
      context.handle(
          _replyToMessageIdMeta,
          replyToMessageId.isAcceptableOrUnknown(
              data['reply_to_message_id']!, _replyToMessageIdMeta));
    }
    if (data.containsKey('is_edited')) {
      context.handle(_isEditedMeta,
          isEdited.isAcceptableOrUnknown(data['is_edited']!, _isEditedMeta));
    }
    if (data.containsKey('is_deleted')) {
      context.handle(_isDeletedMeta,
          isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta));
    }
    if (data.containsKey('is_read')) {
      context.handle(_isReadMeta,
          isRead.isAcceptableOrUnknown(data['is_read']!, _isReadMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('read_at')) {
      context.handle(_readAtMeta,
          readAt.isAcceptableOrUnknown(data['read_at']!, _readAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sender_name')) {
      context.handle(
          _senderNameMeta,
          senderName.isAcceptableOrUnknown(
              data['sender_name']!, _senderNameMeta));
    }
    if (data.containsKey('sender_surname')) {
      context.handle(
          _senderSurnameMeta,
          senderSurname.isAcceptableOrUnknown(
              data['sender_surname']!, _senderSurnameMeta));
    }
    if (data.containsKey('sender_nickname')) {
      context.handle(
          _senderNicknameMeta,
          senderNickname.isAcceptableOrUnknown(
              data['sender_nickname']!, _senderNicknameMeta));
    }
    if (data.containsKey('sender_avatar_url')) {
      context.handle(
          _senderAvatarUrlMeta,
          senderAvatarUrl.isAcceptableOrUnknown(
              data['sender_avatar_url']!, _senderAvatarUrlMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('read_by_json')) {
      context.handle(
          _readByJsonMeta,
          readByJson.isAcceptableOrUnknown(
              data['read_by_json']!, _readByJsonMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Message map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Message(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      chatId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}chat_id'])!,
      senderId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sender_id'])!,
      messageText: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}message_text'])!,
      messageType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}message_type'])!,
      replyToMessageId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}reply_to_message_id']),
      isEdited: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_edited'])!,
      isDeleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_deleted'])!,
      isRead: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_read'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      readAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}read_at']),
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      senderName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sender_name'])!,
      senderSurname: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sender_surname'])!,
      senderNickname: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}sender_nickname'])!,
      senderAvatarUrl: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}sender_avatar_url']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      readByJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}read_by_json']),
    );
  }

  @override
  $MessagesTable createAlias(String alias) {
    return $MessagesTable(attachedDatabase, alias);
  }
}

class Message extends DataClass implements Insertable<Message> {
  final String id;
  final String chatId;
  final String senderId;
  final String messageText;
  final String messageType;
  final String? replyToMessageId;
  final bool isEdited;
  final bool isDeleted;
  final bool isRead;
  final DateTime createdAt;
  final DateTime? readAt;
  final DateTime updatedAt;
  final String senderName;
  final String senderSurname;
  final String senderNickname;
  final String? senderAvatarUrl;
  final String status;
  final String? readByJson;
  const Message(
      {required this.id,
      required this.chatId,
      required this.senderId,
      required this.messageText,
      required this.messageType,
      this.replyToMessageId,
      required this.isEdited,
      required this.isDeleted,
      required this.isRead,
      required this.createdAt,
      this.readAt,
      required this.updatedAt,
      required this.senderName,
      required this.senderSurname,
      required this.senderNickname,
      this.senderAvatarUrl,
      required this.status,
      this.readByJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['chat_id'] = Variable<String>(chatId);
    map['sender_id'] = Variable<String>(senderId);
    map['message_text'] = Variable<String>(messageText);
    map['message_type'] = Variable<String>(messageType);
    if (!nullToAbsent || replyToMessageId != null) {
      map['reply_to_message_id'] = Variable<String>(replyToMessageId);
    }
    map['is_edited'] = Variable<bool>(isEdited);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['is_read'] = Variable<bool>(isRead);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || readAt != null) {
      map['read_at'] = Variable<DateTime>(readAt);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['sender_name'] = Variable<String>(senderName);
    map['sender_surname'] = Variable<String>(senderSurname);
    map['sender_nickname'] = Variable<String>(senderNickname);
    if (!nullToAbsent || senderAvatarUrl != null) {
      map['sender_avatar_url'] = Variable<String>(senderAvatarUrl);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || readByJson != null) {
      map['read_by_json'] = Variable<String>(readByJson);
    }
    return map;
  }

  MessagesCompanion toCompanion(bool nullToAbsent) {
    return MessagesCompanion(
      id: Value(id),
      chatId: Value(chatId),
      senderId: Value(senderId),
      messageText: Value(messageText),
      messageType: Value(messageType),
      replyToMessageId: replyToMessageId == null && nullToAbsent
          ? const Value.absent()
          : Value(replyToMessageId),
      isEdited: Value(isEdited),
      isDeleted: Value(isDeleted),
      isRead: Value(isRead),
      createdAt: Value(createdAt),
      readAt:
          readAt == null && nullToAbsent ? const Value.absent() : Value(readAt),
      updatedAt: Value(updatedAt),
      senderName: Value(senderName),
      senderSurname: Value(senderSurname),
      senderNickname: Value(senderNickname),
      senderAvatarUrl: senderAvatarUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(senderAvatarUrl),
      status: Value(status),
      readByJson: readByJson == null && nullToAbsent
          ? const Value.absent()
          : Value(readByJson),
    );
  }

  factory Message.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Message(
      id: serializer.fromJson<String>(json['id']),
      chatId: serializer.fromJson<String>(json['chatId']),
      senderId: serializer.fromJson<String>(json['senderId']),
      messageText: serializer.fromJson<String>(json['messageText']),
      messageType: serializer.fromJson<String>(json['messageType']),
      replyToMessageId: serializer.fromJson<String?>(json['replyToMessageId']),
      isEdited: serializer.fromJson<bool>(json['isEdited']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      isRead: serializer.fromJson<bool>(json['isRead']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      readAt: serializer.fromJson<DateTime?>(json['readAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      senderName: serializer.fromJson<String>(json['senderName']),
      senderSurname: serializer.fromJson<String>(json['senderSurname']),
      senderNickname: serializer.fromJson<String>(json['senderNickname']),
      senderAvatarUrl: serializer.fromJson<String?>(json['senderAvatarUrl']),
      status: serializer.fromJson<String>(json['status']),
      readByJson: serializer.fromJson<String?>(json['readByJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'chatId': serializer.toJson<String>(chatId),
      'senderId': serializer.toJson<String>(senderId),
      'messageText': serializer.toJson<String>(messageText),
      'messageType': serializer.toJson<String>(messageType),
      'replyToMessageId': serializer.toJson<String?>(replyToMessageId),
      'isEdited': serializer.toJson<bool>(isEdited),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'isRead': serializer.toJson<bool>(isRead),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'readAt': serializer.toJson<DateTime?>(readAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'senderName': serializer.toJson<String>(senderName),
      'senderSurname': serializer.toJson<String>(senderSurname),
      'senderNickname': serializer.toJson<String>(senderNickname),
      'senderAvatarUrl': serializer.toJson<String?>(senderAvatarUrl),
      'status': serializer.toJson<String>(status),
      'readByJson': serializer.toJson<String?>(readByJson),
    };
  }

  Message copyWith(
          {String? id,
          String? chatId,
          String? senderId,
          String? messageText,
          String? messageType,
          Value<String?> replyToMessageId = const Value.absent(),
          bool? isEdited,
          bool? isDeleted,
          bool? isRead,
          DateTime? createdAt,
          Value<DateTime?> readAt = const Value.absent(),
          DateTime? updatedAt,
          String? senderName,
          String? senderSurname,
          String? senderNickname,
          Value<String?> senderAvatarUrl = const Value.absent(),
          String? status,
          Value<String?> readByJson = const Value.absent()}) =>
      Message(
        id: id ?? this.id,
        chatId: chatId ?? this.chatId,
        senderId: senderId ?? this.senderId,
        messageText: messageText ?? this.messageText,
        messageType: messageType ?? this.messageType,
        replyToMessageId: replyToMessageId.present
            ? replyToMessageId.value
            : this.replyToMessageId,
        isEdited: isEdited ?? this.isEdited,
        isDeleted: isDeleted ?? this.isDeleted,
        isRead: isRead ?? this.isRead,
        createdAt: createdAt ?? this.createdAt,
        readAt: readAt.present ? readAt.value : this.readAt,
        updatedAt: updatedAt ?? this.updatedAt,
        senderName: senderName ?? this.senderName,
        senderSurname: senderSurname ?? this.senderSurname,
        senderNickname: senderNickname ?? this.senderNickname,
        senderAvatarUrl: senderAvatarUrl.present
            ? senderAvatarUrl.value
            : this.senderAvatarUrl,
        status: status ?? this.status,
        readByJson: readByJson.present ? readByJson.value : this.readByJson,
      );
  Message copyWithCompanion(MessagesCompanion data) {
    return Message(
      id: data.id.present ? data.id.value : this.id,
      chatId: data.chatId.present ? data.chatId.value : this.chatId,
      senderId: data.senderId.present ? data.senderId.value : this.senderId,
      messageText:
          data.messageText.present ? data.messageText.value : this.messageText,
      messageType:
          data.messageType.present ? data.messageType.value : this.messageType,
      replyToMessageId: data.replyToMessageId.present
          ? data.replyToMessageId.value
          : this.replyToMessageId,
      isEdited: data.isEdited.present ? data.isEdited.value : this.isEdited,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      isRead: data.isRead.present ? data.isRead.value : this.isRead,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      readAt: data.readAt.present ? data.readAt.value : this.readAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      senderName:
          data.senderName.present ? data.senderName.value : this.senderName,
      senderSurname: data.senderSurname.present
          ? data.senderSurname.value
          : this.senderSurname,
      senderNickname: data.senderNickname.present
          ? data.senderNickname.value
          : this.senderNickname,
      senderAvatarUrl: data.senderAvatarUrl.present
          ? data.senderAvatarUrl.value
          : this.senderAvatarUrl,
      status: data.status.present ? data.status.value : this.status,
      readByJson:
          data.readByJson.present ? data.readByJson.value : this.readByJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Message(')
          ..write('id: $id, ')
          ..write('chatId: $chatId, ')
          ..write('senderId: $senderId, ')
          ..write('messageText: $messageText, ')
          ..write('messageType: $messageType, ')
          ..write('replyToMessageId: $replyToMessageId, ')
          ..write('isEdited: $isEdited, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('isRead: $isRead, ')
          ..write('createdAt: $createdAt, ')
          ..write('readAt: $readAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('senderName: $senderName, ')
          ..write('senderSurname: $senderSurname, ')
          ..write('senderNickname: $senderNickname, ')
          ..write('senderAvatarUrl: $senderAvatarUrl, ')
          ..write('status: $status, ')
          ..write('readByJson: $readByJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      chatId,
      senderId,
      messageText,
      messageType,
      replyToMessageId,
      isEdited,
      isDeleted,
      isRead,
      createdAt,
      readAt,
      updatedAt,
      senderName,
      senderSurname,
      senderNickname,
      senderAvatarUrl,
      status,
      readByJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Message &&
          other.id == this.id &&
          other.chatId == this.chatId &&
          other.senderId == this.senderId &&
          other.messageText == this.messageText &&
          other.messageType == this.messageType &&
          other.replyToMessageId == this.replyToMessageId &&
          other.isEdited == this.isEdited &&
          other.isDeleted == this.isDeleted &&
          other.isRead == this.isRead &&
          other.createdAt == this.createdAt &&
          other.readAt == this.readAt &&
          other.updatedAt == this.updatedAt &&
          other.senderName == this.senderName &&
          other.senderSurname == this.senderSurname &&
          other.senderNickname == this.senderNickname &&
          other.senderAvatarUrl == this.senderAvatarUrl &&
          other.status == this.status &&
          other.readByJson == this.readByJson);
}

class MessagesCompanion extends UpdateCompanion<Message> {
  final Value<String> id;
  final Value<String> chatId;
  final Value<String> senderId;
  final Value<String> messageText;
  final Value<String> messageType;
  final Value<String?> replyToMessageId;
  final Value<bool> isEdited;
  final Value<bool> isDeleted;
  final Value<bool> isRead;
  final Value<DateTime> createdAt;
  final Value<DateTime?> readAt;
  final Value<DateTime> updatedAt;
  final Value<String> senderName;
  final Value<String> senderSurname;
  final Value<String> senderNickname;
  final Value<String?> senderAvatarUrl;
  final Value<String> status;
  final Value<String?> readByJson;
  final Value<int> rowid;
  const MessagesCompanion({
    this.id = const Value.absent(),
    this.chatId = const Value.absent(),
    this.senderId = const Value.absent(),
    this.messageText = const Value.absent(),
    this.messageType = const Value.absent(),
    this.replyToMessageId = const Value.absent(),
    this.isEdited = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.isRead = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.readAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.senderName = const Value.absent(),
    this.senderSurname = const Value.absent(),
    this.senderNickname = const Value.absent(),
    this.senderAvatarUrl = const Value.absent(),
    this.status = const Value.absent(),
    this.readByJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MessagesCompanion.insert({
    required String id,
    required String chatId,
    required String senderId,
    required String messageText,
    this.messageType = const Value.absent(),
    this.replyToMessageId = const Value.absent(),
    this.isEdited = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.isRead = const Value.absent(),
    required DateTime createdAt,
    this.readAt = const Value.absent(),
    required DateTime updatedAt,
    this.senderName = const Value.absent(),
    this.senderSurname = const Value.absent(),
    this.senderNickname = const Value.absent(),
    this.senderAvatarUrl = const Value.absent(),
    this.status = const Value.absent(),
    this.readByJson = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        chatId = Value(chatId),
        senderId = Value(senderId),
        messageText = Value(messageText),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<Message> custom({
    Expression<String>? id,
    Expression<String>? chatId,
    Expression<String>? senderId,
    Expression<String>? messageText,
    Expression<String>? messageType,
    Expression<String>? replyToMessageId,
    Expression<bool>? isEdited,
    Expression<bool>? isDeleted,
    Expression<bool>? isRead,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? readAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? senderName,
    Expression<String>? senderSurname,
    Expression<String>? senderNickname,
    Expression<String>? senderAvatarUrl,
    Expression<String>? status,
    Expression<String>? readByJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (chatId != null) 'chat_id': chatId,
      if (senderId != null) 'sender_id': senderId,
      if (messageText != null) 'message_text': messageText,
      if (messageType != null) 'message_type': messageType,
      if (replyToMessageId != null) 'reply_to_message_id': replyToMessageId,
      if (isEdited != null) 'is_edited': isEdited,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (isRead != null) 'is_read': isRead,
      if (createdAt != null) 'created_at': createdAt,
      if (readAt != null) 'read_at': readAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (senderName != null) 'sender_name': senderName,
      if (senderSurname != null) 'sender_surname': senderSurname,
      if (senderNickname != null) 'sender_nickname': senderNickname,
      if (senderAvatarUrl != null) 'sender_avatar_url': senderAvatarUrl,
      if (status != null) 'status': status,
      if (readByJson != null) 'read_by_json': readByJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MessagesCompanion copyWith(
      {Value<String>? id,
      Value<String>? chatId,
      Value<String>? senderId,
      Value<String>? messageText,
      Value<String>? messageType,
      Value<String?>? replyToMessageId,
      Value<bool>? isEdited,
      Value<bool>? isDeleted,
      Value<bool>? isRead,
      Value<DateTime>? createdAt,
      Value<DateTime?>? readAt,
      Value<DateTime>? updatedAt,
      Value<String>? senderName,
      Value<String>? senderSurname,
      Value<String>? senderNickname,
      Value<String?>? senderAvatarUrl,
      Value<String>? status,
      Value<String?>? readByJson,
      Value<int>? rowid}) {
    return MessagesCompanion(
      id: id ?? this.id,
      chatId: chatId ?? this.chatId,
      senderId: senderId ?? this.senderId,
      messageText: messageText ?? this.messageText,
      messageType: messageType ?? this.messageType,
      replyToMessageId: replyToMessageId ?? this.replyToMessageId,
      isEdited: isEdited ?? this.isEdited,
      isDeleted: isDeleted ?? this.isDeleted,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
      readAt: readAt ?? this.readAt,
      updatedAt: updatedAt ?? this.updatedAt,
      senderName: senderName ?? this.senderName,
      senderSurname: senderSurname ?? this.senderSurname,
      senderNickname: senderNickname ?? this.senderNickname,
      senderAvatarUrl: senderAvatarUrl ?? this.senderAvatarUrl,
      status: status ?? this.status,
      readByJson: readByJson ?? this.readByJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (chatId.present) {
      map['chat_id'] = Variable<String>(chatId.value);
    }
    if (senderId.present) {
      map['sender_id'] = Variable<String>(senderId.value);
    }
    if (messageText.present) {
      map['message_text'] = Variable<String>(messageText.value);
    }
    if (messageType.present) {
      map['message_type'] = Variable<String>(messageType.value);
    }
    if (replyToMessageId.present) {
      map['reply_to_message_id'] = Variable<String>(replyToMessageId.value);
    }
    if (isEdited.present) {
      map['is_edited'] = Variable<bool>(isEdited.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (isRead.present) {
      map['is_read'] = Variable<bool>(isRead.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (readAt.present) {
      map['read_at'] = Variable<DateTime>(readAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (senderName.present) {
      map['sender_name'] = Variable<String>(senderName.value);
    }
    if (senderSurname.present) {
      map['sender_surname'] = Variable<String>(senderSurname.value);
    }
    if (senderNickname.present) {
      map['sender_nickname'] = Variable<String>(senderNickname.value);
    }
    if (senderAvatarUrl.present) {
      map['sender_avatar_url'] = Variable<String>(senderAvatarUrl.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (readByJson.present) {
      map['read_by_json'] = Variable<String>(readByJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessagesCompanion(')
          ..write('id: $id, ')
          ..write('chatId: $chatId, ')
          ..write('senderId: $senderId, ')
          ..write('messageText: $messageText, ')
          ..write('messageType: $messageType, ')
          ..write('replyToMessageId: $replyToMessageId, ')
          ..write('isEdited: $isEdited, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('isRead: $isRead, ')
          ..write('createdAt: $createdAt, ')
          ..write('readAt: $readAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('senderName: $senderName, ')
          ..write('senderSurname: $senderSurname, ')
          ..write('senderNickname: $senderNickname, ')
          ..write('senderAvatarUrl: $senderAvatarUrl, ')
          ..write('status: $status, ')
          ..write('readByJson: $readByJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ChatsTable chats = $ChatsTable(this);
  late final $MessagesTable messages = $MessagesTable(this);
  late final Index idxChatsUpdatedAt = Index('idx_chats_updated_at',
      'CREATE INDEX idx_chats_updated_at ON chats (updated_at)');
  late final Index idxChatsSource = Index(
      'idx_chats_source', 'CREATE INDEX idx_chats_source ON chats (source)');
  late final Index idxMessagesChatCreated = Index('idx_messages_chat_created',
      'CREATE INDEX idx_messages_chat_created ON messages (chat_id, created_at)');
  late final Index idxMessagesSender = Index('idx_messages_sender',
      'CREATE INDEX idx_messages_sender ON messages (sender_id)');
  late final Index idxMessagesReply = Index('idx_messages_reply',
      'CREATE INDEX idx_messages_reply ON messages (reply_to_message_id)');
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        chats,
        messages,
        idxChatsUpdatedAt,
        idxChatsSource,
        idxMessagesChatCreated,
        idxMessagesSender,
        idxMessagesReply
      ];
}

typedef $$ChatsTableCreateCompanionBuilder = ChatsCompanion Function({
  required String id,
  required String chatType,
  Value<String> title,
  Value<String?> avatarUrl,
  Value<String?> remotePeerId,
  Value<String?> otherUserId,
  Value<String?> otherUserName,
  Value<String?> otherUserSurname,
  Value<String?> otherUserNickname,
  Value<String?> otherUserEmail,
  Value<bool?> otherUserApproved,
  Value<String?> otherUserBio,
  Value<String?> otherUserAvatarUrl,
  Value<bool?> otherUserIsOnline,
  Value<DateTime?> otherUserLastSeen,
  Value<String?> lastMessageId,
  Value<String?> lastMessageText,
  Value<String?> lastMessageType,
  Value<String?> lastMessageSenderId,
  Value<DateTime?> lastMessageCreatedAt,
  Value<int> unreadCount,
  Value<bool> isDeleted,
  required DateTime createdAt,
  required DateTime updatedAt,
  required String source,
  Value<int> rowid,
});
typedef $$ChatsTableUpdateCompanionBuilder = ChatsCompanion Function({
  Value<String> id,
  Value<String> chatType,
  Value<String> title,
  Value<String?> avatarUrl,
  Value<String?> remotePeerId,
  Value<String?> otherUserId,
  Value<String?> otherUserName,
  Value<String?> otherUserSurname,
  Value<String?> otherUserNickname,
  Value<String?> otherUserEmail,
  Value<bool?> otherUserApproved,
  Value<String?> otherUserBio,
  Value<String?> otherUserAvatarUrl,
  Value<bool?> otherUserIsOnline,
  Value<DateTime?> otherUserLastSeen,
  Value<String?> lastMessageId,
  Value<String?> lastMessageText,
  Value<String?> lastMessageType,
  Value<String?> lastMessageSenderId,
  Value<DateTime?> lastMessageCreatedAt,
  Value<int> unreadCount,
  Value<bool> isDeleted,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String> source,
  Value<int> rowid,
});

class $$ChatsTableFilterComposer extends Composer<_$AppDatabase, $ChatsTable> {
  $$ChatsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get chatType => $composableBuilder(
      column: $table.chatType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get avatarUrl => $composableBuilder(
      column: $table.avatarUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get remotePeerId => $composableBuilder(
      column: $table.remotePeerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get otherUserId => $composableBuilder(
      column: $table.otherUserId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get otherUserName => $composableBuilder(
      column: $table.otherUserName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get otherUserSurname => $composableBuilder(
      column: $table.otherUserSurname,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get otherUserNickname => $composableBuilder(
      column: $table.otherUserNickname,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get otherUserEmail => $composableBuilder(
      column: $table.otherUserEmail,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get otherUserApproved => $composableBuilder(
      column: $table.otherUserApproved,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get otherUserBio => $composableBuilder(
      column: $table.otherUserBio, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get otherUserAvatarUrl => $composableBuilder(
      column: $table.otherUserAvatarUrl,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get otherUserIsOnline => $composableBuilder(
      column: $table.otherUserIsOnline,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get otherUserLastSeen => $composableBuilder(
      column: $table.otherUserLastSeen,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastMessageId => $composableBuilder(
      column: $table.lastMessageId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastMessageText => $composableBuilder(
      column: $table.lastMessageText,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastMessageType => $composableBuilder(
      column: $table.lastMessageType,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastMessageSenderId => $composableBuilder(
      column: $table.lastMessageSenderId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastMessageCreatedAt => $composableBuilder(
      column: $table.lastMessageCreatedAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get unreadCount => $composableBuilder(
      column: $table.unreadCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDeleted => $composableBuilder(
      column: $table.isDeleted, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get source => $composableBuilder(
      column: $table.source, builder: (column) => ColumnFilters(column));
}

class $$ChatsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChatsTable> {
  $$ChatsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get chatType => $composableBuilder(
      column: $table.chatType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get avatarUrl => $composableBuilder(
      column: $table.avatarUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get remotePeerId => $composableBuilder(
      column: $table.remotePeerId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get otherUserId => $composableBuilder(
      column: $table.otherUserId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get otherUserName => $composableBuilder(
      column: $table.otherUserName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get otherUserSurname => $composableBuilder(
      column: $table.otherUserSurname,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get otherUserNickname => $composableBuilder(
      column: $table.otherUserNickname,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get otherUserEmail => $composableBuilder(
      column: $table.otherUserEmail,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get otherUserApproved => $composableBuilder(
      column: $table.otherUserApproved,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get otherUserBio => $composableBuilder(
      column: $table.otherUserBio,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get otherUserAvatarUrl => $composableBuilder(
      column: $table.otherUserAvatarUrl,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get otherUserIsOnline => $composableBuilder(
      column: $table.otherUserIsOnline,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get otherUserLastSeen => $composableBuilder(
      column: $table.otherUserLastSeen,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastMessageId => $composableBuilder(
      column: $table.lastMessageId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastMessageText => $composableBuilder(
      column: $table.lastMessageText,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastMessageType => $composableBuilder(
      column: $table.lastMessageType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastMessageSenderId => $composableBuilder(
      column: $table.lastMessageSenderId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastMessageCreatedAt => $composableBuilder(
      column: $table.lastMessageCreatedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get unreadCount => $composableBuilder(
      column: $table.unreadCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
      column: $table.isDeleted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get source => $composableBuilder(
      column: $table.source, builder: (column) => ColumnOrderings(column));
}

class $$ChatsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChatsTable> {
  $$ChatsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get chatType =>
      $composableBuilder(column: $table.chatType, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get avatarUrl =>
      $composableBuilder(column: $table.avatarUrl, builder: (column) => column);

  GeneratedColumn<String> get remotePeerId => $composableBuilder(
      column: $table.remotePeerId, builder: (column) => column);

  GeneratedColumn<String> get otherUserId => $composableBuilder(
      column: $table.otherUserId, builder: (column) => column);

  GeneratedColumn<String> get otherUserName => $composableBuilder(
      column: $table.otherUserName, builder: (column) => column);

  GeneratedColumn<String> get otherUserSurname => $composableBuilder(
      column: $table.otherUserSurname, builder: (column) => column);

  GeneratedColumn<String> get otherUserNickname => $composableBuilder(
      column: $table.otherUserNickname, builder: (column) => column);

  GeneratedColumn<String> get otherUserEmail => $composableBuilder(
      column: $table.otherUserEmail, builder: (column) => column);

  GeneratedColumn<bool> get otherUserApproved => $composableBuilder(
      column: $table.otherUserApproved, builder: (column) => column);

  GeneratedColumn<String> get otherUserBio => $composableBuilder(
      column: $table.otherUserBio, builder: (column) => column);

  GeneratedColumn<String> get otherUserAvatarUrl => $composableBuilder(
      column: $table.otherUserAvatarUrl, builder: (column) => column);

  GeneratedColumn<bool> get otherUserIsOnline => $composableBuilder(
      column: $table.otherUserIsOnline, builder: (column) => column);

  GeneratedColumn<DateTime> get otherUserLastSeen => $composableBuilder(
      column: $table.otherUserLastSeen, builder: (column) => column);

  GeneratedColumn<String> get lastMessageId => $composableBuilder(
      column: $table.lastMessageId, builder: (column) => column);

  GeneratedColumn<String> get lastMessageText => $composableBuilder(
      column: $table.lastMessageText, builder: (column) => column);

  GeneratedColumn<String> get lastMessageType => $composableBuilder(
      column: $table.lastMessageType, builder: (column) => column);

  GeneratedColumn<String> get lastMessageSenderId => $composableBuilder(
      column: $table.lastMessageSenderId, builder: (column) => column);

  GeneratedColumn<DateTime> get lastMessageCreatedAt => $composableBuilder(
      column: $table.lastMessageCreatedAt, builder: (column) => column);

  GeneratedColumn<int> get unreadCount => $composableBuilder(
      column: $table.unreadCount, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$ChatsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ChatsTable,
    Chat,
    $$ChatsTableFilterComposer,
    $$ChatsTableOrderingComposer,
    $$ChatsTableAnnotationComposer,
    $$ChatsTableCreateCompanionBuilder,
    $$ChatsTableUpdateCompanionBuilder,
    (Chat, BaseReferences<_$AppDatabase, $ChatsTable, Chat>),
    Chat,
    PrefetchHooks Function()> {
  $$ChatsTableTableManager(_$AppDatabase db, $ChatsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> chatType = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String?> avatarUrl = const Value.absent(),
            Value<String?> remotePeerId = const Value.absent(),
            Value<String?> otherUserId = const Value.absent(),
            Value<String?> otherUserName = const Value.absent(),
            Value<String?> otherUserSurname = const Value.absent(),
            Value<String?> otherUserNickname = const Value.absent(),
            Value<String?> otherUserEmail = const Value.absent(),
            Value<bool?> otherUserApproved = const Value.absent(),
            Value<String?> otherUserBio = const Value.absent(),
            Value<String?> otherUserAvatarUrl = const Value.absent(),
            Value<bool?> otherUserIsOnline = const Value.absent(),
            Value<DateTime?> otherUserLastSeen = const Value.absent(),
            Value<String?> lastMessageId = const Value.absent(),
            Value<String?> lastMessageText = const Value.absent(),
            Value<String?> lastMessageType = const Value.absent(),
            Value<String?> lastMessageSenderId = const Value.absent(),
            Value<DateTime?> lastMessageCreatedAt = const Value.absent(),
            Value<int> unreadCount = const Value.absent(),
            Value<bool> isDeleted = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String> source = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ChatsCompanion(
            id: id,
            chatType: chatType,
            title: title,
            avatarUrl: avatarUrl,
            remotePeerId: remotePeerId,
            otherUserId: otherUserId,
            otherUserName: otherUserName,
            otherUserSurname: otherUserSurname,
            otherUserNickname: otherUserNickname,
            otherUserEmail: otherUserEmail,
            otherUserApproved: otherUserApproved,
            otherUserBio: otherUserBio,
            otherUserAvatarUrl: otherUserAvatarUrl,
            otherUserIsOnline: otherUserIsOnline,
            otherUserLastSeen: otherUserLastSeen,
            lastMessageId: lastMessageId,
            lastMessageText: lastMessageText,
            lastMessageType: lastMessageType,
            lastMessageSenderId: lastMessageSenderId,
            lastMessageCreatedAt: lastMessageCreatedAt,
            unreadCount: unreadCount,
            isDeleted: isDeleted,
            createdAt: createdAt,
            updatedAt: updatedAt,
            source: source,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String chatType,
            Value<String> title = const Value.absent(),
            Value<String?> avatarUrl = const Value.absent(),
            Value<String?> remotePeerId = const Value.absent(),
            Value<String?> otherUserId = const Value.absent(),
            Value<String?> otherUserName = const Value.absent(),
            Value<String?> otherUserSurname = const Value.absent(),
            Value<String?> otherUserNickname = const Value.absent(),
            Value<String?> otherUserEmail = const Value.absent(),
            Value<bool?> otherUserApproved = const Value.absent(),
            Value<String?> otherUserBio = const Value.absent(),
            Value<String?> otherUserAvatarUrl = const Value.absent(),
            Value<bool?> otherUserIsOnline = const Value.absent(),
            Value<DateTime?> otherUserLastSeen = const Value.absent(),
            Value<String?> lastMessageId = const Value.absent(),
            Value<String?> lastMessageText = const Value.absent(),
            Value<String?> lastMessageType = const Value.absent(),
            Value<String?> lastMessageSenderId = const Value.absent(),
            Value<DateTime?> lastMessageCreatedAt = const Value.absent(),
            Value<int> unreadCount = const Value.absent(),
            Value<bool> isDeleted = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            required String source,
            Value<int> rowid = const Value.absent(),
          }) =>
              ChatsCompanion.insert(
            id: id,
            chatType: chatType,
            title: title,
            avatarUrl: avatarUrl,
            remotePeerId: remotePeerId,
            otherUserId: otherUserId,
            otherUserName: otherUserName,
            otherUserSurname: otherUserSurname,
            otherUserNickname: otherUserNickname,
            otherUserEmail: otherUserEmail,
            otherUserApproved: otherUserApproved,
            otherUserBio: otherUserBio,
            otherUserAvatarUrl: otherUserAvatarUrl,
            otherUserIsOnline: otherUserIsOnline,
            otherUserLastSeen: otherUserLastSeen,
            lastMessageId: lastMessageId,
            lastMessageText: lastMessageText,
            lastMessageType: lastMessageType,
            lastMessageSenderId: lastMessageSenderId,
            lastMessageCreatedAt: lastMessageCreatedAt,
            unreadCount: unreadCount,
            isDeleted: isDeleted,
            createdAt: createdAt,
            updatedAt: updatedAt,
            source: source,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$ChatsTable, Chat>(table),
                    BaseReferences<_$AppDatabase, $ChatsTable, Chat>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ChatsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ChatsTable,
    Chat,
    $$ChatsTableFilterComposer,
    $$ChatsTableOrderingComposer,
    $$ChatsTableAnnotationComposer,
    $$ChatsTableCreateCompanionBuilder,
    $$ChatsTableUpdateCompanionBuilder,
    (Chat, BaseReferences<_$AppDatabase, $ChatsTable, Chat>),
    Chat,
    PrefetchHooks Function()>;
typedef $$MessagesTableCreateCompanionBuilder = MessagesCompanion Function({
  required String id,
  required String chatId,
  required String senderId,
  required String messageText,
  Value<String> messageType,
  Value<String?> replyToMessageId,
  Value<bool> isEdited,
  Value<bool> isDeleted,
  Value<bool> isRead,
  required DateTime createdAt,
  Value<DateTime?> readAt,
  required DateTime updatedAt,
  Value<String> senderName,
  Value<String> senderSurname,
  Value<String> senderNickname,
  Value<String?> senderAvatarUrl,
  Value<String> status,
  Value<String?> readByJson,
  Value<int> rowid,
});
typedef $$MessagesTableUpdateCompanionBuilder = MessagesCompanion Function({
  Value<String> id,
  Value<String> chatId,
  Value<String> senderId,
  Value<String> messageText,
  Value<String> messageType,
  Value<String?> replyToMessageId,
  Value<bool> isEdited,
  Value<bool> isDeleted,
  Value<bool> isRead,
  Value<DateTime> createdAt,
  Value<DateTime?> readAt,
  Value<DateTime> updatedAt,
  Value<String> senderName,
  Value<String> senderSurname,
  Value<String> senderNickname,
  Value<String?> senderAvatarUrl,
  Value<String> status,
  Value<String?> readByJson,
  Value<int> rowid,
});

class $$MessagesTableFilterComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get chatId => $composableBuilder(
      column: $table.chatId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get senderId => $composableBuilder(
      column: $table.senderId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get messageText => $composableBuilder(
      column: $table.messageText, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get messageType => $composableBuilder(
      column: $table.messageType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get replyToMessageId => $composableBuilder(
      column: $table.replyToMessageId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isEdited => $composableBuilder(
      column: $table.isEdited, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDeleted => $composableBuilder(
      column: $table.isDeleted, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isRead => $composableBuilder(
      column: $table.isRead, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get readAt => $composableBuilder(
      column: $table.readAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get senderName => $composableBuilder(
      column: $table.senderName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get senderSurname => $composableBuilder(
      column: $table.senderSurname, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get senderNickname => $composableBuilder(
      column: $table.senderNickname,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get senderAvatarUrl => $composableBuilder(
      column: $table.senderAvatarUrl,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get readByJson => $composableBuilder(
      column: $table.readByJson, builder: (column) => ColumnFilters(column));
}

class $$MessagesTableOrderingComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get chatId => $composableBuilder(
      column: $table.chatId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get senderId => $composableBuilder(
      column: $table.senderId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get messageText => $composableBuilder(
      column: $table.messageText, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get messageType => $composableBuilder(
      column: $table.messageType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get replyToMessageId => $composableBuilder(
      column: $table.replyToMessageId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isEdited => $composableBuilder(
      column: $table.isEdited, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
      column: $table.isDeleted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isRead => $composableBuilder(
      column: $table.isRead, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get readAt => $composableBuilder(
      column: $table.readAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get senderName => $composableBuilder(
      column: $table.senderName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get senderSurname => $composableBuilder(
      column: $table.senderSurname,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get senderNickname => $composableBuilder(
      column: $table.senderNickname,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get senderAvatarUrl => $composableBuilder(
      column: $table.senderAvatarUrl,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get readByJson => $composableBuilder(
      column: $table.readByJson, builder: (column) => ColumnOrderings(column));
}

class $$MessagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get chatId =>
      $composableBuilder(column: $table.chatId, builder: (column) => column);

  GeneratedColumn<String> get senderId =>
      $composableBuilder(column: $table.senderId, builder: (column) => column);

  GeneratedColumn<String> get messageText => $composableBuilder(
      column: $table.messageText, builder: (column) => column);

  GeneratedColumn<String> get messageType => $composableBuilder(
      column: $table.messageType, builder: (column) => column);

  GeneratedColumn<String> get replyToMessageId => $composableBuilder(
      column: $table.replyToMessageId, builder: (column) => column);

  GeneratedColumn<bool> get isEdited =>
      $composableBuilder(column: $table.isEdited, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<bool> get isRead =>
      $composableBuilder(column: $table.isRead, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get readAt =>
      $composableBuilder(column: $table.readAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get senderName => $composableBuilder(
      column: $table.senderName, builder: (column) => column);

  GeneratedColumn<String> get senderSurname => $composableBuilder(
      column: $table.senderSurname, builder: (column) => column);

  GeneratedColumn<String> get senderNickname => $composableBuilder(
      column: $table.senderNickname, builder: (column) => column);

  GeneratedColumn<String> get senderAvatarUrl => $composableBuilder(
      column: $table.senderAvatarUrl, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get readByJson => $composableBuilder(
      column: $table.readByJson, builder: (column) => column);
}

class $$MessagesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MessagesTable,
    Message,
    $$MessagesTableFilterComposer,
    $$MessagesTableOrderingComposer,
    $$MessagesTableAnnotationComposer,
    $$MessagesTableCreateCompanionBuilder,
    $$MessagesTableUpdateCompanionBuilder,
    (Message, BaseReferences<_$AppDatabase, $MessagesTable, Message>),
    Message,
    PrefetchHooks Function()> {
  $$MessagesTableTableManager(_$AppDatabase db, $MessagesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> chatId = const Value.absent(),
            Value<String> senderId = const Value.absent(),
            Value<String> messageText = const Value.absent(),
            Value<String> messageType = const Value.absent(),
            Value<String?> replyToMessageId = const Value.absent(),
            Value<bool> isEdited = const Value.absent(),
            Value<bool> isDeleted = const Value.absent(),
            Value<bool> isRead = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> readAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String> senderName = const Value.absent(),
            Value<String> senderSurname = const Value.absent(),
            Value<String> senderNickname = const Value.absent(),
            Value<String?> senderAvatarUrl = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> readByJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MessagesCompanion(
            id: id,
            chatId: chatId,
            senderId: senderId,
            messageText: messageText,
            messageType: messageType,
            replyToMessageId: replyToMessageId,
            isEdited: isEdited,
            isDeleted: isDeleted,
            isRead: isRead,
            createdAt: createdAt,
            readAt: readAt,
            updatedAt: updatedAt,
            senderName: senderName,
            senderSurname: senderSurname,
            senderNickname: senderNickname,
            senderAvatarUrl: senderAvatarUrl,
            status: status,
            readByJson: readByJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String chatId,
            required String senderId,
            required String messageText,
            Value<String> messageType = const Value.absent(),
            Value<String?> replyToMessageId = const Value.absent(),
            Value<bool> isEdited = const Value.absent(),
            Value<bool> isDeleted = const Value.absent(),
            Value<bool> isRead = const Value.absent(),
            required DateTime createdAt,
            Value<DateTime?> readAt = const Value.absent(),
            required DateTime updatedAt,
            Value<String> senderName = const Value.absent(),
            Value<String> senderSurname = const Value.absent(),
            Value<String> senderNickname = const Value.absent(),
            Value<String?> senderAvatarUrl = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> readByJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MessagesCompanion.insert(
            id: id,
            chatId: chatId,
            senderId: senderId,
            messageText: messageText,
            messageType: messageType,
            replyToMessageId: replyToMessageId,
            isEdited: isEdited,
            isDeleted: isDeleted,
            isRead: isRead,
            createdAt: createdAt,
            readAt: readAt,
            updatedAt: updatedAt,
            senderName: senderName,
            senderSurname: senderSurname,
            senderNickname: senderNickname,
            senderAvatarUrl: senderAvatarUrl,
            status: status,
            readByJson: readByJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$MessagesTable, Message>(table),
                    BaseReferences<_$AppDatabase, $MessagesTable, Message>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$MessagesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MessagesTable,
    Message,
    $$MessagesTableFilterComposer,
    $$MessagesTableOrderingComposer,
    $$MessagesTableAnnotationComposer,
    $$MessagesTableCreateCompanionBuilder,
    $$MessagesTableUpdateCompanionBuilder,
    (Message, BaseReferences<_$AppDatabase, $MessagesTable, Message>),
    Message,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ChatsTableTableManager get chats =>
      $$ChatsTableTableManager(_db, _db.chats);
  $$MessagesTableTableManager get messages =>
      $$MessagesTableTableManager(_db, _db.messages);
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appDatabase)
final appDatabaseProvider = AppDatabaseProvider._();

final class AppDatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  AppDatabaseProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'appDatabaseProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return appDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$appDatabaseHash() => r'd9c5f93766493bae2e3480ec16908cee3767947d';
