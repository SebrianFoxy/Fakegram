import 'dart:async';
import 'package:fakegram/features/auth/domain/entities/user_entity.dart';
import 'package:fakegram/features/auth/domain/services/user_service.dart';
import 'package:fakegram/features/auth/presentation/providers/user_providers.dart';
import 'package:fakegram/features/chat/domain/entities/message_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../../core/di/service_locator.dart';
import '../../../../../core/network/error_handling/error_handler.dart';
import '../../../domain/entities/last_message_entity.dart';
import '../../../domain/entities/pagination_messages_entity.dart';
import '../../../domain/transports/message_transport.dart';
import '../../../domain/transports/transport_events.dart';
import '../../providers/message_transport_provider.dart';
import '../chat/chat_notifier.dart';

part 'message_notifier.freezed.dart';
part 'message_notifier.g.dart';
part 'message_state.dart';

enum LoadDirection { initial, older, newer }

@riverpod
class MessageNotifier extends _$MessageNotifier {
  late UserService _userService;
  MessageTransport? _transport;
  StreamSubscription<MessageEntity>? _incomingSub;
  StreamSubscription<ReadReceipt>? _readsSub;
  StreamSubscription<DeletedEvent>? _deletesSub;
  StreamSubscription<EditedEvent>? _editsSub;

  static const int _messagesPerPage = 40;

  String? _currentChatId;
  String? _currentUserId;
  bool _isLoadingMore = false;
  bool _isLoadingNewer = false;
  bool _hasUnread = false;
  int _totalUnread = 0;
  int? _firstUnreadIndex;
  final Set<String> _loadedMessageIds = {};
  PaginationMessagesEntity? _lastPaginationEntity;

  @override
  MessageState build() {
    final selectedChat = ref.watch(selectedChatProvider);
    final userId = ref.watch(currentUserIdProvider);

    _userService = getIt<UserService>();

    ref.onDispose(_disposeSubscriptions);

    if (userId == null) {
      return const MessageState.loading();
    }

    if (selectedChat == null) {
      return const MessageState.initial();
    }

    _transport = ref.watch(messageTransportProvider(selectedChat.id));
    _initializeChat(selectedChat, userId);

    return const MessageState.loading();
  }

  void _disposeSubscriptions() {
    _incomingSub?.cancel();
    _readsSub?.cancel();
    _deletesSub?.cancel();
    _editsSub?.cancel();
  }

  void _initializeChat(dynamic selectedChat, String userId) {
    _currentChatId = selectedChat.id as String;
    _currentUserId = userId;
    _resetPagination();
    _subscribeToTransport(_currentChatId!);
    _loadInitialMessages(chatId: _getChatID());
  }

  void _subscribeToTransport(String chatId) {
    final t = _transport!;
    _incomingSub = t.incoming(chatId).listen(_handleIncoming);
    _readsSub = t.readReceipts(chatId).listen(_handleReadReceipt);
    _deletesSub = t.deletions(chatId).listen(_handleDeletion);
    _editsSub = t.edits(chatId).listen(_handleEdit);
  }

  Future<void> editMessage({
    required String messageId,
    required String newMessageText,
  }) async {
    if (!_canEditMessage(messageId, newMessageText)) return;

    final currentState = state as MessageStateSuccess;
    final originalMessage = _findMessageById(currentState.messages, messageId);
    if (originalMessage == null) {
      debugPrint('❌ Message $messageId not found');
      return;
    }

    try {
      if (originalMessage.senderId != _currentUserId) {
        debugPrint('❌ Cannot edit message: not owner');
        return;
      }

      final placeholder = _createEditPlaceholder(originalMessage, newMessageText);
      final updated = _updateMessageAndReplies(
        currentState.messages,
        messageId,
        placeholder,
      );
      _updateStateAfterEdit(updated, messageId);

      final messageData = await _transport!.edit(
        messageId: messageId,
        text: newMessageText,
      );

      if (_isLastMessage(originalMessage, currentState.messages)) {
        _updateLastMessage(messageData, newMessageText, 'text');
      }

      clearEditMessage();
    } catch (error) {
      _handleEditError(error, messageId, originalMessage);
    }
  }

  Future<void> loadOlderMessages() => _loadMessages(
    chatId: _getChatID(),
    direction: LoadDirection.older,
  );

  Future<void> loadNewerMessages() => _loadMessages(
    chatId: _getChatID(),
    direction: LoadDirection.newer,
  );

  Future<void> jumpToMessage({
    required String messageId,
    required String messageDate,
  }) async {
    if (_currentChatId == null || _currentUserId == null) return;

    if (_currentChatId!.startsWith('peer_')) {
      return;
    }

    _loadedMessageIds.clear();
    _resetPagination();
    state = const MessageState.loading();

    return _loadMessages(
      chatId: _getChatID(),
      direction: LoadDirection.initial,
      cursor: messageDate,
      jumpToMessageId: messageId,
    );
  }

  Future<void> sendMessage({
    required String messageText,
    required String messageType,
    MessageEntity? replyToMessage,
    String? replyToMessageId,
  }) async {
    if (!_canSendMessage(messageText)) return;

    try {
      final userData = await _userService.getCurrentUser();
      final tempMessage = _createTempMessage(
        messageText: messageText,
        messageType: messageType,
        replyToMessage: replyToMessage,
        replyToMessageId: replyToMessageId,
        userData: userData,
      );

      clearReplyingMessage();
      _addTempMessage(tempMessage);

      final messageData = await _transport!.send(
        chatId: _currentChatId!,
        text: messageText,
        type: messageType,
        replyToMessage: replyToMessage,
        replyToMessageId: replyToMessageId,
        senderUser: userData,
      );

      _replaceTempMessage(tempMessage.id, messageData);
      _updateLastMessage(messageData, messageText, messageType);
      _handleReadReceipts();
      _scrollToSentMessage(messageData);
    } catch (error) {
      _handleSendError(error, messageText);
    }
  }

  Future<void> deleteMessage({required String messageId}) async {
    if (!_canDeleteMessage(messageId)) return;

    try {
      if (state is! MessageStateSuccess) return;
      final currentState = state as MessageStateSuccess;

      final deletedMessage = _findMessageById(currentState.messages, messageId);
      if (deletedMessage == null) return;

      final isLastMessage = _isLastMessage(deletedMessage, currentState.messages);
      final deletedPlaceholder = _createDeletedPlaceholder(deletedMessage);
      final updated = _removeMessageAndUpdateReplies(
        currentState.messages,
        messageId,
        deletedPlaceholder,
      );
      debugPrint('deleteMessageUpdateMessage: $updated');

      _loadedMessageIds.remove(messageId);
      _totalUnread = _calculateNewUnreadCount(
        currentTotal: _totalUnread,
        deletedMessage: deletedMessage,
      );

      _recalculateFirstUnreadIndex(updated);
      _updateStateAfterDelete(updated, messageId);

      await _transport!.delete(messageId: messageId);
      _clearReplyingIfTargetDeleted(messageId);

      if (isLastMessage) {
        final newLast = _findNewLastMessage(updated, messageId);
        _updateLastMessage(
          newLast ?? deletedMessage,
          newLast?.messageText ?? '',
          newLast?.messageType ?? 'deleted',
        );
      }
    } catch (error) {
      await _handleDeleteError(error, messageId);
    }
  }

  Future<void> markMessagesAsReadOnView(List<String> messageIds) async {
    if (!_canMarkMessagesAsRead(messageIds)) return;

    final currentState = state as MessageStateSuccess;
    final unread = _getUnreadMessageIds(currentState.messages, messageIds);
    if (unread.isEmpty) return;

    final lastId = unread.last;
    await _transport!.sendReadReceipt(
      chatId: _currentChatId!,
      lastReadMessageId: lastId,
      readAll: false,
    );
    _markMessagesAsRead(unread);
  }

  void clearReplyingMessage() {
    state = (state as MessageStateSuccess).copyWith(replyingToMessage: null);
  }

  void setReplyingMessage(MessageEntity message) {
    state = (state as MessageStateSuccess).copyWith(replyingToMessage: message);
  }

  void clearEditMessage() {
    state = (state as MessageStateSuccess).copyWith(editingMessage: null);
  }

  void setEditMessage(MessageEntity message) {
    state = (state as MessageStateSuccess).copyWith(editingMessage: message);
  }

  void _clearReplyingIfTargetDeleted(String deletedMessageId) {
    if (state is! MessageStateSuccess) return;
    final currentState = state as MessageStateSuccess;

    if (currentState.replyingToMessage?.id == deletedMessageId) {
      clearReplyingMessage();

      if (kDebugMode) {
        print('   🧹 Cleared reply preview for deleted message $deletedMessageId');
      }
    }

    if (currentState.editingMessage?.id == deletedMessageId) {
      clearEditMessage();

      if (kDebugMode) {
        print('   🧹 Cleared edit preview for deleted message $deletedMessageId');
      }
    }
  }

  void _handleIncoming(MessageEntity newMessage) {
    if (state is! MessageStateSuccess) return;
    final currentState = state as MessageStateSuccess;

    if (_loadedMessageIds.contains(newMessage.id)) return;
    if (_isTempDuplicate(currentState.messages, newMessage)) return;

    _loadedMessageIds.add(newMessage.id);
    final updated = _updateMessageStatus(newMessage);
    final sorted = _sortMessagesByDate([...currentState.messages, updated]);

    _updateUnreadCountForNewMessage(updated);
    _recalculateFirstUnreadIndex(sorted);

    state = currentState.copyWith(
      messages: sorted,
      totalUnread: _totalUnread,
      firstUnreadIndex: _firstUnreadIndex,
    );
  }

  void _handleReadReceipt(ReadReceipt receipt) {
    if (!_isRelevantReadEvent(receipt.chatId, receipt.userId)) return;
    if (state is! MessageStateSuccess) return;

    if (receipt.readAll) {
      final ids = _getAllUnreadSenderMessageIds();
      if (ids.isEmpty) return;
      _markMessagesAsRead(ids, readAt: receipt.readAt);
    } else {
      final ids = _getMessageIdsUpToIndex(receipt.lastReadMessageId);
      if (ids.isEmpty) return;
      _markMessagesAsRead(ids, readAt: receipt.readAt);
    }
  }

  void _handleDeletion(DeletedEvent event) {
    if (event.chatId != _currentChatId) return;
    if (state is! MessageStateSuccess) return;

    final target = _findMessageById(
      (state as MessageStateSuccess).messages,
      event.messageId,
    );
    if (target == null) return;

    _clearReplyingIfTargetDeleted(event.messageId);

    if (event.confirm) {
      if (event.deletedBy == _currentUserId) {
        _handleDeletedConfirm(event.messageId, target);
      }
    } else {
      _handleDeletedAction(event.messageId, target);
    }
  }

  void _handleEdit(EditedEvent event) {
    if (event.chatId != _currentChatId) return;
    if (state is! MessageStateSuccess) return;

    final currentState = state as MessageStateSuccess;
    final existing = _findMessageById(currentState.messages, event.message.id);
    if (existing == null) return;
    if (event.editedBy == _currentUserId) return;

    final updated = _updateMessageAndReplies(
      currentState.messages,
      event.message.id,
      event.message,
    );
    _updateStateAfterEdit(updated, event.message.id);
  }

  Future<void> _loadMessages({
    required String chatId,
    required LoadDirection direction,
    String? cursor,
    String? jumpToMessageId,
  }) async {
    if (!_canLoadMore(direction)) return;

    _updateLoadingState(direction, true);
    try {
      final entity = await _fetchMessages(chatId, direction, cursor);
      final messages = _processNewMessages(entity.messages, direction);

      _lastPaginationEntity = entity;
      _totalUnread = entity.totalUnread;
      _recalculateFirstUnreadIndex(messages);

      _updateStateAfterLoad(messages, entity, direction, jumpToMessageId);
    } catch (error) {
      _handleError(error);
    } finally {
      _updateLoadingState(direction, false);
    }
  }

  Future<void> _loadInitialMessages({required String chatId}) =>
      _loadMessages(chatId: chatId, direction: LoadDirection.initial);

  bool _canLoadMore(LoadDirection direction) {
    if (_currentChatId == null) return false;

    return switch (direction) {
      LoadDirection.initial => true,
      LoadDirection.older =>
      (_lastPaginationEntity?.hasMoreOlder ?? true) && !_isLoadingMore,
      LoadDirection.newer =>
      (_lastPaginationEntity?.hasMoreNewer ?? true) && !_isLoadingNewer,
    };
  }

  void _updateLoadingState(LoadDirection direction, bool isLoading) {
    switch (direction) {
      case LoadDirection.older:
        _isLoadingMore = isLoading;
        break;
      case LoadDirection.newer:
        _isLoadingNewer = isLoading;
        break;
      case LoadDirection.initial:
        break;
    }
  }

  Future<PaginationMessagesEntity> _fetchMessages(
      String chatId,
      LoadDirection direction,
      String? cursor,
      ) {
    final t = _transport!;
    return switch (direction) {
      LoadDirection.initial => t.loadInitial(
        chatId: chatId,
        cursor: cursor,
        limit: _messagesPerPage,
      ),
      LoadDirection.older => t.loadOlder(
        chatId: chatId,
        cursor: cursor ?? _lastPaginationEntity?.olderCursor ?? _getDefaultCursor(),
        limit: _messagesPerPage,
      ),
      LoadDirection.newer => t.loadNewer(
        chatId: chatId,
        cursor: cursor ?? _lastPaginationEntity?.newerCursor ?? _getDefaultCursor(),
        limit: _messagesPerPage,
      ),
    };
  }

  String _getDefaultCursor() => DateTime.now().toUtc().toIso8601String();

  List<MessageEntity> _processNewMessages(
      List<MessageEntity> messages,
      LoadDirection direction,
      ) {
    final newMessages = messages
        .where((m) => !_loadedMessageIds.contains(m.id))
        .map(_updateMessageStatus)
        .toList();

    _loadedMessageIds.addAll(newMessages.map((m) => m.id));
    return _mergeMessages(newMessages, direction);
  }

  List<MessageEntity> _mergeMessages(
      List<MessageEntity> newMessages,
      LoadDirection direction,
      ) {
    if (state is! MessageStateSuccess || direction == LoadDirection.initial) {
      return _sortMessagesByDate(newMessages);
    }

    final currentMessages = (state as MessageStateSuccess).messages;
    final merged = direction == LoadDirection.older
        ? [...newMessages, ...currentMessages]
        : [...currentMessages, ...newMessages];

    return _sortMessagesByDate(merged);
  }

  void _updateStateAfterLoad(
      List<MessageEntity> messages,
      PaginationMessagesEntity entity,
      LoadDirection direction,
      String? jumpToMessageId,
      ) {
    switch (direction) {
      case LoadDirection.initial:
        _setInitialState(messages, entity, jumpToMessageId);
        break;
      case LoadDirection.older:
        _updateOlderState(messages, entity);
        break;
      case LoadDirection.newer:
        _updateNewerState(messages, entity);
        break;
    }
  }

  void _setInitialState(
      List<MessageEntity> messages,
      PaginationMessagesEntity entity,
      String? jumpToMessageId,
      ) {
    state = MessageState.success(
      messages: messages,
      hasMoreOlder: entity.hasMoreOlder,
      hasMoreNewer: entity.hasMoreNewer,
      isLoadingMore: false,
      isLoadingNewer: false,
      olderCursor: entity.olderCursor,
      newerCursor: entity.newerCursor,
      totalUnread: entity.totalUnread,
      firstUnreadIndex: _firstUnreadIndex,
      jumpToMessageId: jumpToMessageId,
    );
  }

  void _updateOlderState(List<MessageEntity> messages, PaginationMessagesEntity entity) {
    if (state is! MessageStateSuccess) return;
    final currentState = state as MessageStateSuccess;
    state = currentState.copyWith(
      messages: messages,
      hasMoreOlder: entity.hasMoreOlder,
      olderCursor: entity.olderCursor,
      isLoadingMore: false,
      firstUnreadIndex: _firstUnreadIndex,
    );
  }

  void _updateNewerState(List<MessageEntity> messages, PaginationMessagesEntity entity) {
    if (state is! MessageStateSuccess) return;
    final currentState = state as MessageStateSuccess;
    state = currentState.copyWith(
      messages: messages,
      hasMoreNewer: entity.hasMoreNewer,
      newerCursor: entity.newerCursor,
      isLoadingNewer: false,
      firstUnreadIndex: _firstUnreadIndex,
    );
  }

  String _getChatID() {
    final chat = ref.read(selectedChatProvider);
    if (chat == null) throw StateError('No chat selected');
    return chat.id;
  }

  bool _canSendMessage(String messageText) {
    if (_currentChatId == null || _currentUserId == null) return false;
    if (messageText.trim().isEmpty) return false;
    return true;
  }

  MessageEntity _createTempMessage({
    required String messageText,
    required String messageType,
    required UserEntity? userData,
    MessageEntity? replyToMessage,
    String? replyToMessageId,
  }) {
    return MessageEntity(
      id: _generateTempId(),
      chatId: _currentChatId.toString(),
      senderId: _currentUserId!,
      messageText: messageText,
      messageType: messageType,
      replyToMessageId: replyToMessageId,
      isEdited: false,
      isDeleted: false,
      isRead: true,
      createdAt: DateTime.now().toLocal(),
      readAt: DateTime.now(),
      readBy: null,
      senderName: userData?.name ?? 'You',
      senderSurname: userData?.surname ?? '',
      senderNickname: userData?.nickname ?? 'you',
      senderAvatarUrl: null,
      status: MessageStatus.sending,
      replyToMessage: replyToMessage,
    );
  }

  String _generateTempId() => 'temp_${DateTime.now().millisecondsSinceEpoch}';

  bool _isLastMessage(MessageEntity message, List<MessageEntity> messages) {
    if (messages.isEmpty) return false;

    final sorted = List<MessageEntity>.from(messages)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted.first.id == message.id;
  }

  void _updateLastMessage(MessageEntity messageData, String messageText, String messageType,) {
    final lastMessageEntity = LastMessageEntity(
      id: messageData.id,
      chatId: _currentChatId!,
      senderId: _currentUserId!,
      messageText: messageText,
      messageType: messageType,
      isEdited: false,
      isDeleted: false,
      createdAt: messageData.createdAt,
    );

    ref.read(chatProvider.notifier).updateLastMessage(
      chatId: _currentChatId!,
      message: lastMessageEntity,
    );
  }

  MessageEntity? _findNewLastMessage(List<MessageEntity> messages, String deletedMessageId) {
    final active = messages
        .where((m) => m.id != deletedMessageId && !m.isDeleted)
        .toList();
    if (active.isEmpty) return null;

    active.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return active.first;
  }

  void _handleReadReceipts() {
    if (_totalUnread > 0) {
      _transport!.sendReadReceipt(
        chatId: _currentChatId!,
        lastReadMessageId: '',
        readAll: true,
      );
    }
  }

  void _scrollToSentMessage(MessageEntity messageData) {
    ref.read(scrollToSentMessageActionProvider.notifier).state = (
      messageId: messageData.id,
      messageDate: messageData.createdAt.toUtc().toIso8601String(),
    );
  }

  void _addTempMessage(MessageEntity tempMessage) {
    if (state is! MessageStateSuccess) return;
    final currentState = state as MessageStateSuccess;

    _loadedMessageIds.add(tempMessage.id);

    final sorted = _sortMessagesByDate([...currentState.messages, tempMessage]);

    state = currentState.copyWith(messages: sorted);
  }

  void _replaceTempMessage(String tempId, MessageEntity messageData) {
    if (state is! MessageStateSuccess) return;
    final currentState = state as MessageStateSuccess;

    _updateLoadedMessageIds(tempId, messageData.id);

    final serverMessage = _createServerMessage(messageData);
    final updatedMessages = _replaceMessageInList(
      currentState.messages,
      tempId,
      serverMessage,
    );

    state = currentState.copyWith(messages: updatedMessages);
  }

  void _updateLoadedMessageIds(String oldId, String newId) {
    _loadedMessageIds.remove(oldId);
    _loadedMessageIds.add(newId);
  }

  List<MessageEntity> _replaceMessageInList(List<MessageEntity> messages, String tempId, MessageEntity serverMessage,) {
    final filtered = messages.where((m) => m.id != tempId).toList();
    filtered.add(serverMessage);

    return _sortMessagesByDate(filtered);
  }

  MessageEntity _createServerMessage(MessageEntity messageData) {
    return messageData.copyWith(
      isRead: true,
      readAt: messageData.readAt ?? DateTime.now(),
      status: MessageStatus.sent,
      createdAt: messageData.createdAt.toLocal(),
    );
  }

  void _handleSendError(Object error, String messageText) {
    final exception = ErrorHandler.handleError(error);
    debugPrint('❌ Ошибка отправки сообщения: $exception');

    if (state is! MessageStateSuccess) return;
    final currentState = state as MessageStateSuccess;
    final updated = currentState.messages.map((message) {
      if (message.id.startsWith('temp_') &&
          message.status == MessageStatus.sending &&
          message.messageText == messageText) {
        return message.copyWith(status: MessageStatus.error);
      }
      return message;
    }).toList();

    state = currentState.copyWith(messages: updated);
  }

  bool _canDeleteMessage(String messageId) {
    if (_currentChatId == null || _currentUserId == null || messageId.isEmpty) {
      return false;
    }
    return state is MessageStateSuccess;
  }

  MessageEntity? _findMessageById(List<MessageEntity> messages, String messageId) {
    try {
      return messages.firstWhere((m) => m.id == messageId);
    } catch (_) {
      return null;
    }
  }

  MessageEntity _createDeletedPlaceholder(MessageEntity message) {
    return message.copyWith(
      isDeleted: true,
      messageText: '',
      messageType: 'deleted',
      senderName: '',
      senderSurname: '',
      senderNickname: '',
      senderAvatarUrl: null,
      replyToMessage: null,
      replyToMessageId: null,
    );
  }

  List<MessageEntity> _removeMessageAndUpdateReplies(List<MessageEntity> messages, String messageId, MessageEntity deletedPlaceholder,) {
    return messages
        .map((m) {
      final isReplyToTarget = m.replyToMessage?.id == messageId;
      return isReplyToTarget
          ? m.copyWith(replyToMessage: deletedPlaceholder)
          : m;
    })
        .where((m) => m.id != messageId)
        .toList();
  }

  int _calculateNewUnreadCount({
    required int currentTotal,
    required MessageEntity deletedMessage,
  }) {
    if (!deletedMessage.isRead && deletedMessage.senderId != _currentUserId) {
      return (currentTotal - 1).clamp(0, currentTotal);
    }
    return currentTotal;
  }

  void _updateStateAfterDelete(List<MessageEntity> updated, String messageId) {
    state = (state as MessageStateSuccess).copyWith(
      messages: updated,
      totalUnread: _totalUnread,
      firstUnreadIndex: _firstUnreadIndex,
    );
  }

  Future<void> _handleDeleteError(dynamic error, String messageId) async {
    debugPrint('❌ DeleteMessageError: $error');
    final exception = ErrorHandler.handleError(error);

    if (state is MessageStateSuccess && _currentChatId != null) {
      await _restoreMessagesAfterError();
      _showTemporaryError(exception.toString());
    } else {
      state = MessageState.error(error: exception);
    }
  }

  Future<void> _restoreMessagesAfterError() async {
    try {
      if (ref.read(selectedChatProvider) != null) {
        await _loadInitialMessages(chatId: _getChatID());
      }
    } catch (e) {
      debugPrint('Failed to restore messages: $e');
    }
  }

  void _showTemporaryError(String errorMessage) {
    state = (state as MessageStateSuccess).copyWith(error: errorMessage);
    Future.delayed(const Duration(seconds: 3), () {
      if (state is MessageStateSuccess) {
        final updatedState = state as MessageStateSuccess;
        if (updatedState.error == errorMessage) {
          state = updatedState.copyWith(error: null);
        }
      }
    });
  }

  bool _canMarkMessagesAsRead(List<String> messageIds) {
    return messageIds.isNotEmpty &&
        _currentChatId != null &&
        _currentUserId != null &&
        state is MessageStateSuccess;
  }

  List<String> _getUnreadMessageIds(
      List<MessageEntity> messages,
      List<String> messageIds,
      ) {
    final map = <String, MessageEntity>{
      for (final m in messages) m.id: m,
    };
    return messageIds.where((id) {
      final m = map[id];
      return m != null && !m.isRead && m.senderId != _currentUserId;
    }).toList();
  }

  void _markMessagesAsRead(List<String> messageIds, {DateTime? readAt}) {
    if (!_canMarkMessagesAsRead(messageIds)) return;

    final currentState = state as MessageStateSuccess;
    final updated = _updateMessagesReadStatus(
      currentState.messages,
      messageIds,
      readAt: readAt,
    );
    _updateUnreadCount(updated);
    _recalculateFirstUnreadIndex(updated);
    state = currentState.copyWith(
      messages: updated,
      totalUnread: _totalUnread,
      firstUnreadIndex: _firstUnreadIndex,
    );
  }

  List<MessageEntity> _updateMessagesReadStatus(
      List<MessageEntity> messages,
      List<String> messageIds, {
        DateTime? readAt,
      }) {
    return messages.map((m) {
      if (messageIds.contains(m.id) &&
          (!m.isRead || m.status != MessageStatus.read)) {
        return m.copyWith(
          isRead: true,
          readAt: readAt ?? DateTime.now(),
          status: MessageStatus.read,
        );
      }
      return m;
    }).toList();
  }

  void _updateUnreadCount(List<MessageEntity> messages) {
    _totalUnread = messages
        .where((m) => !m.isRead && m.senderId != _currentUserId)
        .length;
  }

  bool _isRelevantReadEvent(String? chatId, String? userId) {
    if (chatId != _currentChatId) return false;
    if (userId == _currentUserId) return false;
    return true;
  }

  List<String> _getMessageIdsUpToIndex(String lastReadMessageId) {
    final currentState = state as MessageStateSuccess;
    final idx = currentState.messages.indexWhere((m) => m.id == lastReadMessageId);
    if (idx == -1) return [];
    return currentState.messages
        .take(idx + 1)
        .where((m) => m.senderId == _currentUserId &&
        (!m.isRead || m.status != MessageStatus.read))
        .map((m) => m.id)
        .toList();
  }

  List<String> _getAllUnreadSenderMessageIds() {
    final currentState = state as MessageStateSuccess;
    return currentState.messages
        .where((m) => m.senderId == _currentUserId && !m.isRead)
        .map((m) => m.id)
        .toList();
  }

  bool _isTempDuplicate(List<MessageEntity> messages, MessageEntity newMessage) {
    return messages.any((m) =>
    m.id.startsWith('temp_') &&
        m.messageText == newMessage.messageText &&
        m.senderId == newMessage.senderId &&
        (m.createdAt.second == newMessage.createdAt.second ||
            m.createdAt.isAtSameMomentAs(newMessage.createdAt)));
  }

  void _updateUnreadCountForNewMessage(MessageEntity message) {
    if (!message.isRead && message.senderId != _currentUserId) {
      _totalUnread++;
    }
  }

  void _handleError(Object error) {
    final exception = ErrorHandler.handleError(error);
    debugPrint('Error: $exception');

    if (state is MessageStateSuccess) {
      state = (state as MessageStateSuccess).copyWith(
        error: exception.toString(),
        isLoadingMore: false,
        isLoadingNewer: false,
      );
    }
  }

  void _handleDeletedAction(String messageId, MessageEntity target) {
    final updated = _performDeleteFromState(messageId, target);
    if (target.senderId != _currentUserId && !target.isRead) {
      _totalUnread = (_totalUnread - 1).clamp(0, _totalUnread);
    }
    _recalculateFirstUnreadIndex(updated);
    state = (state as MessageStateSuccess).copyWith(
      messages: updated,
      totalUnread: _totalUnread,
      firstUnreadIndex: _firstUnreadIndex,
    );
  }

  void _handleDeletedConfirm(String messageId, MessageEntity target) {
    final updated = _performDeleteFromState(messageId, target);
    _recalculateFirstUnreadIndex(updated);
    state = (state as MessageStateSuccess).copyWith(
      messages: updated,
      firstUnreadIndex: _firstUnreadIndex,
    );
  }

  List<MessageEntity> _performDeleteFromState(
      String messageId,
      MessageEntity target,
      ) {
    final placeholder = _createDeletedPlaceholder(target);
    final updated = _removeMessageAndUpdateReplies(
      (state as MessageStateSuccess).messages,
      messageId,
      placeholder,
    );
    _loadedMessageIds.remove(messageId);
    return updated;
  }

  Future<void> _handleEditError(
      Object error,
      String messageId,
      MessageEntity oldMessage,
      ) async {
    debugPrint('❌ Failed to edit message $messageId: $error');
    try {
      final currentState = state as MessageStateSuccess;
      final restored = oldMessage.copyWith(
        messageText: oldMessage.messageText,
        status: oldMessage.status,
      );
      final restoredMessages = _updateMessageAndReplies(
        currentState.messages,
        oldMessage.id,
        restored,
      );
      _updateStateAfterEdit(restoredMessages, oldMessage.id);
    } catch (restoreError) {
      debugPrint('❌ Failed to restore: $restoreError');
    }
  }

  void _updateStateAfterEdit(List<MessageEntity> updated, String messageId) {
    state = (state as MessageStateSuccess).copyWith(messages: updated);
    debugPrint('✅ Message $messageId updated in state');
  }

  MessageEntity _createEditPlaceholder(MessageEntity message, String newText) {
    return message.copyWith(isEdited: true, messageText: newText);
  }

  bool _canEditMessage(String messageId, String newText) {
    if (_currentChatId == null || _currentUserId == null) return false;
    if (state is! MessageStateSuccess) return false;
    if (newText.trim().isEmpty) return false;
    return true;
  }

  List<MessageEntity> _updateMessageAndReplies(
      List<MessageEntity> messages,
      String messageId,
      MessageEntity editedMessage,
      ) {
    return messages.map((m) {
      if (m.id == messageId) return editedMessage;

      final isReplyToTarget =
          m.replyToMessageId == messageId ||
              m.replyToMessage?.id == messageId;

      return isReplyToTarget
          ? m.copyWith(replyToMessage: editedMessage)
          : m;
    }).toList();
  }

  List<MessageEntity> _sortMessagesByDate(List<MessageEntity> messages) {
    final sorted = List<MessageEntity>.from(messages);
    sorted.sort((a, b) {
      final cmp = a.createdAt.compareTo(b.createdAt);
      return cmp == 0 ? a.id.compareTo(b.id) : cmp;
    });
    return sorted;
  }

  MessageEntity _updateMessageStatus(MessageEntity message) {
    if (message.senderId == _currentUserId) {
      return message.copyWith(
        isRead: true,
        status: (message.readAt != null && message.isRead)
            ? MessageStatus.read
            : MessageStatus.sent,
      );
    }
    return message.copyWith(
      isRead: message.isRead,
      status: message.isRead ? MessageStatus.read : MessageStatus.sending,
    );
  }

  void _recalculateFirstUnreadIndex(List<MessageEntity> messages) {
    final idx = messages.indexWhere(
          (m) => !m.isRead && m.senderId != _currentUserId,
    );
    if (idx != -1) {
      _firstUnreadIndex = idx;
      _hasUnread = true;
    } else {
      _firstUnreadIndex = null;
      _hasUnread = false;
    }
  }

  void _resetPagination() {
    _isLoadingMore = false;
    _isLoadingNewer = false;
    _totalUnread = 0;
    _hasUnread = false;
    _loadedMessageIds.clear();
    _lastPaginationEntity = null;
  }
}

final messageInputFocusProvider = StateProvider<FocusNode?>((ref) => null);

final scrollToSentMessageActionProvider = StateProvider<({String messageId, String messageDate})?>((ref) => null);