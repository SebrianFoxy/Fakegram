import 'dart:async';
import 'dart:convert';
import 'package:fakegram/features/auth/domain/entities/user_entity.dart';
import 'package:fakegram/features/chat/domain/transports/transport_events.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../auth/presentation/providers/user_providers.dart';
import '../../../webrtc/data/datasources/peer_connection_pool.dart';
import '../../../webrtc/domain/repositories/webrtc_repository.dart';
import '../../../webrtc/presentation/providers/webrtc_providers.dart';
import '../../data/datasource/local/p2p_message_local_datasource.dart';
import '../entities/message_entity.dart';
import '../entities/pagination_messages_entity.dart';
import 'message_transport.dart';

part 'p2p_message_transport.g.dart';

@riverpod
P2PMessageTransport p2pMessageTransport(
    Ref ref,
    String chatId,
    String remotePeerId,
    String remoteUserId) {
  final transport = P2PMessageTransport(
    chatId: chatId,
    remotePeerId: remotePeerId,
    remoteUserId: remoteUserId,
    webrtc: ref.watch(webrtcRepositoryProvider),
    dataSource: ref.watch(p2pMessageLocalDataSourceProvider),
    currentUserId: ref.watch(currentUserIdProvider) ?? '',
  );
  ref.onDispose(transport.dispose);
  return transport;
}

class P2PMessageTransport implements MessageTransport {
  P2PMessageTransport({
    required this.chatId,
    required this.remotePeerId,
    required this.remoteUserId,
    required this.webrtc,
    required this.dataSource,
    required this.currentUserId,
  }) {
    _wireIncoming();
  }

  final String chatId;
  final String currentUserId;
  final String remotePeerId;
  final String remoteUserId;
  final WebrtcRepository webrtc;
  final P2PMessageLocalDataSource dataSource;

  final _incoming = StreamController<MessageEntity>.broadcast();
  final _reads = StreamController<ReadReceipt>.broadcast();
  final _deletes = StreamController<DeletedEvent>.broadcast();
  final _edits = StreamController<EditedEvent>.broadcast();

  StreamSubscription<IncomingP2P>? _incomingSub;

  void _wireIncoming() {
    _incomingSub = webrtc.incoming.listen(_onIncomingPacket);
  }

  void _onIncomingPacket(IncomingP2P packet) {
    if (packet.peerId != remotePeerId) return;

    try {
      final map = jsonDecode(utf8.decode(packet.data)) as Map<String, dynamic>;
      final type = map['type'] as String?;

      switch (type) {
        case 'message':
          final json = map['message'] as Map<String, dynamic>?;
          if (json == null) {
            debugPrint('P2P message: missing message payload');
            return;
          }
          final m = MessageEntity.fromJson(json);
          dataSource.saveMessage(m.chatId, m);
          _incoming.add(m);
          break;

        case 'read':
          final readAtRaw = map['read_at'] as String?;
          _reads.add(ReadReceipt(
            chatId: chatId,
            userId: remoteUserId,
            lastReadMessageId: map['last_read_message_id'] as String? ?? '',
            readAt: readAtRaw != null
                ? DateTime.parse(readAtRaw).toLocal()
                : DateTime.now(),
            readAll: map['read_all'] as bool? ?? false,
          ));
          break;

        case 'delete':
          final messageId = map['message_id'] as String?;
          if (messageId == null) {
            debugPrint('P2P delete: missing message_id');
            return;
          }
          _deletes.add(DeletedEvent(
            chatId: chatId,
            messageId: messageId,
            deletedBy: remoteUserId,
            confirm: false,
          ));
          break;

        case 'edit':
          final json = map['message'] as Map<String, dynamic>?;
          if (json == null) {
            debugPrint('P2P edit: missing message payload');
            return;
          }
          final edited = MessageEntity.fromJson(json);
          dataSource.saveMessage(edited.chatId, edited);
          _edits.add(EditedEvent(
            chatId: edited.chatId,
            message: edited,
            editedBy: remoteUserId,
          ));
          break;

        case 'hello':
          debugPrint('P2P hello (handled by ChatNotifier)');
          break;

        default:
          debugPrint('P2P unknown packet type: $type');
      }
    } catch (e, st) {
      debugPrint('P2P decode error: $e\n$st');
    }
  }

  @override
  Future<PaginationMessagesEntity> loadInitial({
    required String chatId,
    String? cursor,
    int limit = 40,
  }) async {
    final messages = await dataSource.getMessages(chatId);

    return PaginationMessagesEntity(
      messages: messages,
      count: messages.length,
      totalUnread: 0,
      hasMoreOlder: false,
      hasMoreNewer: false,
      firstMsgTime: messages.isNotEmpty ? messages.first.createdAt : null,
      lastMsgTime: messages.isNotEmpty ? messages.last.createdAt : null,
      olderCursor: null,
      newerCursor: null,
    );
  }

  @override
  Future<PaginationMessagesEntity> loadOlder({
    required String chatId,
    required String cursor,
    int limit = 40,
  }) async => PaginationMessagesEntity.empty;

  @override
  Future<PaginationMessagesEntity> loadNewer({
    required String chatId,
    required String cursor,
    int limit = 40,
  }) async => PaginationMessagesEntity.empty;

  @override
  Future<MessageEntity> send({
    required String chatId,
    required String text,
    required String type,
    String? replyToMessageId,
    MessageEntity? replyToMessage,
    UserEntity? senderUser,
  }) async {
    final id = 'p2p_${DateTime.now().microsecondsSinceEpoch}';
    final now = DateTime.now();

    final outgoing = MessageEntity.p2pLocal(
      id: id,
      chatId: chatId,
      senderId: currentUserId,
      text: text,
      createdAt: now,
      replyToMessage: replyToMessage,
      messageType: type,
      senderName: senderUser?.name ?? '',
      senderSurname: senderUser?.surname ?? '',
      senderNickname: senderUser?.nickname ?? '',
      senderAvatarUrl: null,
    );

    final payload = utf8.encoder.convert(jsonEncode({
      'type': 'message',
      'message': outgoing.toJson(),
    }));

    await webrtc.sendWithReconnect(
      remotePeerId: remotePeerId,
      remoteUserId: remoteUserId,
      bytes: payload,
    );
    await dataSource.saveMessage(chatId, outgoing);

    return outgoing;
  }

  @override
  Future<MessageEntity> edit({
    required String messageId,
    required String text,
  }) async {
    final edited = await dataSource.updateMessage(
      messageId,
          (m) => m.copyWith(messageText: text, isEdited: true),
    );

    final payload = utf8.encoder.convert(jsonEncode({
      'type': 'edit',
      'message': edited.toJson(),
    }));
    await webrtc.send(remotePeerId, payload);

    return edited;
  }

  @override
  Future<void> delete({required String messageId}) async {
    await dataSource.deleteMessage(messageId);

    final payload = utf8.encoder.convert(jsonEncode({
      'type': 'delete',
      'message_id': messageId,
      'chat_id': chatId,
    }));
    await webrtc.send(remotePeerId, payload);
  }

  @override
  Stream<MessageEntity> incoming(String chatId) => _incoming.stream;

  @override
  Stream<ReadReceipt> readReceipts(String chatId) => _reads.stream;

  @override
  Stream<DeletedEvent> deletions(String chatId) => _deletes.stream;

  @override
  Stream<EditedEvent> edits(String chatId) => _edits.stream;

  @override
  Future<void> sendReadReceipt({
    required String chatId,
    required String lastReadMessageId,
    required bool readAll,
  }) async {
    final payload = utf8.encoder.convert(jsonEncode({
      'type': 'read',
      'chat_id': chatId,
      'last_read_message_id': lastReadMessageId,
      'read_all': readAll,
      'read_at': DateTime.now().toUtc().toIso8601String(),
    }));
    await webrtc.send(remotePeerId, payload);
  }

  @override
  void dispose() {
    _incomingSub?.cancel();
    _incoming.close();
    _reads.close();
    _deletes.close();
    _edits.close();
  }
}