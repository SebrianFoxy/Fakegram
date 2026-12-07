import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/transports/message_transport.dart';
import '../../domain/transports/p2p_message_transport.dart';
import '../../domain/transports/server_message_transport.dart';
import '../notifier/chat/chat_notifier.dart';

part 'message_transport_provider.g.dart';

@riverpod
MessageTransport messageTransport(Ref ref, String chatId) {
  final chat = ref.watch(chatByIdProvider(chatId));
  if (chat == null) throw StateError('Chat $chatId not found');

  if (chat.chatType != 'peer') {
    return ref.watch(serverMessageTransportProvider);
  }

  final remotePeerId = chat.remotePeerId;
  final remoteUserId = chat.otherUser?.id;

  if (remotePeerId == null || remoteUserId == null) {
    throw StateError('P2P chat $chatId without peerId/userId');
  }

  return ref.watch(p2pMessageTransportProvider(
    chatId,
    remotePeerId,
    remoteUserId,)
  );
}