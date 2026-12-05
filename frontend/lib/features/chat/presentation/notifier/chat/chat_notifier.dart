import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:fakegram/features/auth/domain/services/user_service.dart';
import 'package:fakegram/features/chat/domain/entities/direct_chat_entity.dart';
import 'package:fakegram/features/chat/domain/entities/message_entity.dart';
import 'package:fakegram/features/chat/domain/repositories/chat_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../../../../core/di/service_locator.dart';
import '../../../../../core/network/error_handling/error_handler.dart';
import '../../../../auth/presentation/providers/user_providers.dart';
import '../../../../dht/presentation/providers/dht_providers.dart';
import '../../../../identity/presentation/providers/identity_providers.dart';
import '../../../../p2p/presentation/providers/p2p_providers.dart';
import '../../../../webrtc/data/datasources/peer_connection_pool.dart';
import '../../../../webrtc/presentation/providers/webrtc_providers.dart';
import '../../../../websocket/presentation/providers/websocket_providers.dart';
import '../../../data/datasource/local/chat_dao.dart';
import '../../../data/datasource/local/p2p_message_local_datasource.dart';
import '../../../data/models/chat/direct_chat_model.dart';
import '../../../domain/entities/chat_user_entity.dart';
import '../../../domain/entities/last_message_entity.dart';

part 'chat_notifier.freezed.dart';
part 'chat_notifier.g.dart';
part 'chat_state.dart';

@riverpod
class ChatNotifier extends _$ChatNotifier {
  late ChatRepository _chatRepository;
  late UserService _userService;
  late ChatDao _chatDao;

  static const _searchChatLimit = 20;
  int _searchChatOffset = 0;

  StreamSubscription<P2PConnectionState>? _stateChangesSub;
  StreamSubscription<IncomingP2P>? _rawP2PSub;

  @override
  ChatState build() {
    final userId = ref.watch(currentUserIdProvider);

    if (userId == null || userId.isEmpty) {
      return const ChatState.initial();
    }

    _initializeDependencies();
    _setupSocketListeners();
    _setupP2PListeners();

    ref.onDispose(() {
      _stateChangesSub?.cancel();
      _rawP2PSub?.cancel();
    });

    loadChats();

    return const ChatState.initial();
  }

  void _initializeDependencies() {
    _chatRepository = getIt<ChatRepository>();
    _userService = getIt<UserService>();
    _chatDao = ref.read(chatDaoProvider);
  }

  void _listenToSocketEvent(
      ProviderListenable<Map<String, dynamic>?> provider,
      void Function(Map<String, dynamic>) handler,) {
    ref.listen<Map<String, dynamic>?>(provider, (previous, next) {
      if (next != null) {
        handler(next);
      }
    });
  }

  void _setupSocketListeners() {
    _listenToSocketEvent(chatUpdateProvider, _handleChatUpdate);
    _listenToSocketEvent(chatDeletedProvider, _handleChatDeleted);
    _listenToSocketEvent(unreadCountUpdateProvider, _handleMessageReadEvent);
  }

  void _setupP2PListeners() {
    final webrtc = ref.read(webrtcRepositoryProvider);

    _stateChangesSub?.cancel();
    _stateChangesSub = webrtc.stateChanges.listen(_handleP2PStateChange);

    _rawP2PSub?.cancel();
    _rawP2PSub = webrtc.incoming.listen(_handleRawP2PPacket);
  }

  Future<void> loadChats() async {
    final userId = ref.read(currentUserIdProvider);
    if (userId == null || userId.isEmpty) return;

    try {
      final localChats = await _chatDao.getAllChats();
      if (localChats.isNotEmpty) {
        state = ChatState.successLoading(chats: localChats);
      }
    } catch (e) {
      debugPrint('Failed to load local chats: $e');
    }

    try {
      final serverChats = await _chatRepository.getChats();
      await _chatDao.syncFromServer(serverChats);
      await _syncUIFromDb();
    } on DioException catch (error) {
      if (state is! ChatStateSuccessLoading) {
        _handleLoadError(error);
      }
    } catch (error) {
      if (state is! ChatStateSuccessLoading) {
        _handleLoadError(error);
      }
    }
  }

  Future<bool> createGroupChat({
    required String title,
    required List<String> memberIds,
  }) async {
    try {
      final groupChat = await _chatRepository.createGroupChat(
        title: title,
        membersIDs: memberIds,
      );

      await _chatDao.upsertServerChat(groupChat);
      await _syncUIFromDb();

      return true;
    } on DioException catch (error) {
      _handleLoadError(error);
      return false;
    } catch (error) {
      _handleLoadError(error);
      return false;
    }
  }

  Future<void> searchChats(String query) async {
    if (query.trim().length < 3) {
      clearSearch();
      return;
    }

    state = const ChatState.loading();

    try {
      final chats = await _chatRepository.searchChats(
        query: query.trim(),
        offset: _searchChatOffset,
        limit: _searchChatLimit,
      );

      state = ChatState.searchChatSuccess(chats: chats);
    } on DioException catch (error) {
      _handleLoadError(error);
    } catch (error) {
      _handleLoadError(error);
    }
  }

  Future<DirectChatEntity?> createP2PChat(DirectChatEntity currentChat) async {
    final identity = await ref.read(currentIdentityProvider.future);
    if (identity == null) {
      debugPrint('[P2P] createP2PChat: no identity');
      return null;
    }

    final peer = currentChat.otherUser;
    if (peer == null) return null;

    debugPrint('[P2P] createP2PChat: userId=${peer.id}');

    final manager = ref.read(p2pConnectionManagerProvider);

    String remotePeerId;
    try {
      remotePeerId = await manager.ensureConnected(peer.id);
      debugPrint('[P2P] connected via manager: remotePeerId=$remotePeerId');
    } catch (e) {
      debugPrint('[P2P] all strategies failed for ${peer.id}: $e');
      return null;
    }

    final chatId = _peerChatId(identity.peerId, remotePeerId);

    final existing = await _chatDao.getChatById(chatId);
    if (existing != null) {
      return existing;
    }

    final newChat = DirectChatEntity(
      id: chatId,
      title: currentChat.title,
      otherUser: peer,
      chatType: 'peer',
      remotePeerId: remotePeerId,
      updatedAt: DateTime.now(),
    );

    await _chatDao.upsertP2PChat(newChat);
    await _syncUIFromDb();

    return newChat;
  }

  Future<void> _handleP2PStateChange(P2PConnectionState state) async {
    if (!state.isOpen) return;
    await _sendHello(state.peerId);
  }

  Future<void> _sendHello(String peerId) async {
    try {
      final me = await _userService.getCurrentUser();
      if (me == null) {
        debugPrint('⚠️ _sendHello: current user is null');
        return;
      }

      final webrtc = ref.read(webrtcRepositoryProvider);
      final payload = utf8.encoder.convert(jsonEncode({
        'type': 'hello',
        'user_id': me.id,
        'name': me.name,
        'surname': me.surname,
        'nickname': me.nickname,
        'email': me.email,
        'approved': me.approved,
      }));

      await webrtc.send(peerId, payload);
      debugPrint('👋 Sent hello to $peerId');
    } catch (e) {
      debugPrint('❌ Failed to send hello: $e');
    }
  }

  Future<void> _updateChatFromIncomingMessage(MessageEntity message) async {
    final currentUserId = ref.read(currentUserIdProvider);

    final selectedChat = ref.read(selectedChatProvider);
    final isOpen = selectedChat?.id == message.chatId;

    final isMyMessage = message.senderId == currentUserId;

    final chat = await _chatDao.getChatById(message.chatId);

    if (chat == null) {
      debugPrint('⏳ Message for received before hello, waiting...');
      return;
    }

    final lastMessage = LastMessageEntity(
      id: message.id,
      chatId: message.chatId,
      senderId: message.senderId,
      messageText: message.messageText,
      messageType: message.messageType,
      isEdited: false,
      isDeleted: false,
      createdAt: message.createdAt,
    );

    final newUnread = (isOpen || isMyMessage)
        ? chat.unreadCount
        : chat.unreadCount + 1;

    final updatedChat = chat.copyWith(
      lastMessage: lastMessage,
      unreadCount: newUnread,
      updatedAt: message.createdAt,
    );

    await _chatDao.upsertP2PChat(updatedChat);
    await _syncUIFromDb();
  }

  void _handleRawP2PPacket(IncomingP2P packet) {
    try {
      final map = jsonDecode(utf8.decode(packet.data)) as Map<String, dynamic>;
      final type = map['type'] as String?;

      switch (type) {
        case 'hello':
          _handleHelloPacket(packet.peerId, map);
          break;
        case 'message':
          unawaited(_handleIncomingP2PMessage(packet.peerId, map));
          break;
        case 'edit':
          unawaited(_handleIncomingP2PEdit(packet.peerId, map));
          break;
        case 'delete':
          unawaited(_handleIncomingP2PDelete(packet.peerId, map));
          break;
        default:
          break;
      }
    } catch (e) {
      debugPrint('Failed to parse P2P packet: $e');
    }
  }

  void _handleHelloPacket(String peerId, Map<String, dynamic> map) {
    final userId = map['user_id'] as String?;
    if (userId == null) return;

    final peer = ChatUserEntity(
      id: userId,
      name: map['name'] as String? ?? '',
      surname: map['surname'] as String? ?? '',
      nickname: map['nickname'] as String? ?? '',
      email: map['email'] as String? ?? '',
      approved: map['approved'] as bool? ?? false,
    );

    unawaited(_applyPeerProfile(peerId, peer));
  }

  Future<void> _applyPeerProfile(String remotePeerId, ChatUserEntity peer) async {
    final identity = await ref.read(currentIdentityProvider.future);
    if (identity == null) return;

    final chatId = _peerChatId(identity.peerId, remotePeerId);
    final existing = await _chatDao.getChatById(chatId);

    final fullName = '${peer.name} ${peer.surname}'.trim();
    final title = fullName.isNotEmpty ? fullName : 'P2P чат';

    LastMessageEntity? lastMessage;
    try {
      final messages = await ref
          .read(p2pMessageLocalDataSourceProvider)
          .getMessages(chatId);
      if (messages.isNotEmpty) {
        final last = messages.last;
        lastMessage = LastMessageEntity(
          id: last.id,
          chatId: chatId,
          senderId: last.senderId,
          messageText: last.messageText,
          messageType: last.messageType,
          isEdited: false,
          isDeleted: false,
          createdAt: last.createdAt,
        );
      }
    } catch (e) {
      debugPrint('Failed to load messages for $chatId: $e');
    }

    final updated = existing != null
        ? existing.copyWith(
      title: title,
      otherUser: peer,
      remotePeerId: remotePeerId,
      lastMessage: lastMessage ?? existing.lastMessage,
      updatedAt: lastMessage?.createdAt ?? existing.updatedAt,
    ) : DirectChatEntity(
      id: chatId,
      title: title,
      otherUser: peer,
      remotePeerId: remotePeerId,
      chatType: 'peer',
      lastMessage: lastMessage,
      updatedAt: lastMessage?.createdAt ?? DateTime.now(),
    );

    await _chatDao.upsertP2PChat(updated);
    await _syncUIFromDb();

    debugPrint('👋 Applied hello from $remotePeerId');
  }

  Future<void> _handleIncomingP2PMessage(String peerId, Map<String, dynamic> map,) async {
    final messageJson = map['message'] as Map<String, dynamic>?;
    if (messageJson == null) return;

    MessageEntity message;
    try {
      message = MessageEntity.fromJson(messageJson);
    } catch (e) {
      debugPrint('Failed to parse P2P message: $e');
      return;
    }

    await ref.read(p2pMessageLocalDataSourceProvider).saveMessage(
      message.chatId,
      message,
    );

    await _updateChatFromIncomingMessage(message);

    debugPrint('📥 P2P message saved: ${message.id}');
  }

  Future<void> _handleIncomingP2PEdit(String peerId, Map<String, dynamic> map) async {
    final messageJson = map['message'] as Map<String, dynamic>?;
    if (messageJson == null) return;

    final datasource = ref.read(p2pMessageLocalDataSourceProvider);

    MessageEntity edited;
    try {
      edited = MessageEntity.fromJson(messageJson);
    } catch (e) {
      debugPrint('Failed to parse P2P edit: $e');
      return;
    }

    final existing = await datasource.getMessage(edited.id);
    if (existing == null) {
      debugPrint('P2P edit: message ${edited.id} not found');
      return;
    }

    await datasource.saveMessage(edited.chatId, edited);

    final chat = await _chatDao.getChatById(edited.chatId);
    if (chat == null) return;

    if (chat.lastMessage?.id == edited.id) {
      await updateLastMessage(
        chatId: edited.chatId,
        message: LastMessageEntity(
          id: edited.id,
          chatId: edited.chatId,
          senderId: edited.senderId,
          messageText: edited.messageText,
          messageType: edited.messageType,
          isEdited: true,
          isDeleted: false,
          createdAt: edited.createdAt,
        ),
      );

      debugPrint('✏️ P2P edit: lastMessage updated for ${edited.id}');
    }
  }

  Future<void> _handleIncomingP2PDelete(String peerId, Map<String, dynamic> map) async {
    final messageId = map['message_id'] as String?;
    final chatId = map['chat_id'] as String?;
    if (messageId == null || chatId == null) {
      debugPrint('P2P delete: missing message_id or chat_id');
      return;
    }

    final datasource = ref.read(p2pMessageLocalDataSourceProvider);

    await datasource.deleteMessage(messageId);

    final chat = await _chatDao.getChatById(chatId);
    if (chat == null) {
      debugPrint('P2P delete: chat $chatId not found');
      return;
    }

    if (chat.lastMessage?.id != messageId) {
      debugPrint('🗑️ P2P delete: message $messageId removed (not last)');
      return;
    }

    final messages = await datasource.getMessages(chatId);

    LastMessageEntity newLastMessage;

    if (messages.isNotEmpty) {
      final last = messages.last;
      newLastMessage = LastMessageEntity(
        id: last.id,
        chatId: chatId,
        senderId: last.senderId,
        messageText: last.messageText,
        messageType: last.messageType,
        isEdited: last.isEdited,
        isDeleted: last.isDeleted,
        createdAt: last.createdAt,
      );
    } else {
      newLastMessage = LastMessageEntity(
        id: messageId,
        chatId: chatId,
        senderId: '',
        messageText: '',
        messageType: 'deleted',
        isEdited: false,
        isDeleted: true,
        createdAt: chat.lastMessage?.createdAt ?? DateTime.now(),
      );
    }

    await updateLastMessage(chatId: chatId, message: newLastMessage);

    debugPrint('🗑️ P2P delete: lastMessage updated for $messageId');
  }

  void clearSearch() {
    _syncUIFromDb();
  }

  void _handleLoadError(dynamic error) {
    debugPrint('handleError: $error');
    final exception = error is DioException
        ? ErrorHandler.handleDioError(error)
        : ErrorHandler.handleError(error);
    state = ChatState.error(error: exception.toString());
  }

  Future<void> _handleChatUpdate(Map<String, dynamic> chatData) async {
    debugPrint('🎯 WebSocket: Получено обновление чата: $chatData');

    try {
      if (chatData['chat'] == null) return;

      final updatedChat = DirectChatModel.fromJson(
        chatData['chat'] as Map<String, dynamic>,
      ).toEntity();

      await _chatDao.upsertServerChat(updatedChat);
      await _syncUIFromDb();
    } catch (e) {
      debugPrint('🔴 Ошибка обработки chatUpdate: $e');
    }
  }

  Future<void> _handleMessageReadEvent(Map<String, dynamic> data) async {
    try {
      final chatId = data['chat_id'] as String;
      final userId = data['user_id'] as String;
      final unreadCount = data['unread_count'] as int? ?? 0;

      final currentUserId = ref.read(currentUserIdProvider);
      if (userId != currentUserId) return;

      await _chatDao.updateUnreadCount(chatId, unreadCount);
      await _syncUIFromDb();
    } catch (e) {
      debugPrint('❌ Error handling message read event: $e');
    }
  }

  Future<void> _handleChatDeleted(Map<String, dynamic> data) async {
    try {
      final chatId = data['chat_id'] as String;

      final chat = await _chatDao.getChatById(chatId);
      if (chat == null || chat.chatType == 'peer') return;

      final selected = ref.read(selectedChatProvider);
      if (selected?.id == chatId) {
        ref.read(selectedChatProvider.notifier).state = null;
      }

      await _chatDao.deleteChat(chatId);
      await _syncUIFromDb();
    } catch (e) {
      debugPrint('❌ Error handling chat deleted event: $e');
    }
  }

  Future<void> updateLastMessage({
    required String chatId,
    required LastMessageEntity message,
  }) async {
    final existing = await _chatDao.getChatById(chatId);

    if (existing == null) {
      final selected = ref.read(selectedChatProvider);

      if (selected == null || selected.id != chatId) {
        debugPrint('⚠️ updateLastMessage: chat $chatId not found');
        return;
      }

      final chatWithLastMessage = selected.copyWith(
        lastMessage: message,
        updatedAt: message.createdAt,
      );

      if (chatWithLastMessage.chatType == 'peer') {
        await _chatDao.upsertP2PChat(chatWithLastMessage);
      } else {
        await _chatDao.upsertServerChat(chatWithLastMessage);
      }
    } else {
      await _chatDao.updateLastMessage(chatId, message);
    }

    await _syncUIFromDb();
  }

  Future<void> _syncUIFromDb() async {
    final chats = await _chatDao.getAllChats();
    state = ChatState.successLoading(chats: chats);
  }

  String _peerChatId(String a, String b) {
    final ids = [a, b]..sort();
    return 'peer_${ids[0]}_${ids[1]}';
  }
}

final selectedChatProvider = StateProvider<DirectChatEntity?>((ref) => null);

final chatSelectionStateProvider = Provider<String>((ref) {
  final selectedChat = ref.watch(selectedChatProvider);

  if (selectedChat == null) {
    return "Выберите чат";
  }

  return selectedChat.id;
});

final chatMessagesProvider = StateProvider.family<List<MessageEntity>, String>((ref, chatId) {
  return [
    MessageEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      chatId: '',
      senderId: 'system',
      messageText: 'Начните общение!',
      messageType: 'text',
      replyToMessageId: null,
      isEdited: false,
      isDeleted: false,
      isRead: false,
      createdAt: DateTime.now(),
      readAt: null,
      senderName: '',
      senderSurname: '',
      senderNickname: '',
      senderAvatarUrl: '',
    ),
  ];
});

@riverpod
DirectChatEntity? chatById(Ref ref, String chatId) {
  final state = ref.watch(chatProvider);
  if (state is ChatStateSuccessLoading) {
    final fromState = state.chats.where((c) => c.id == chatId).firstOrNull;
    if (fromState != null) return fromState;
  }

  final selected = ref.watch(selectedChatProvider);
  if (selected?.id == chatId) return selected;

  return null;
}