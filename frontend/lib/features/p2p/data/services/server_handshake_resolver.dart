import 'dart:async';
import '../../../webrtc/data/datasources/signaling_datasource.dart';
import '../../../webrtc/data/models/signal_message.dart';
import '../../domain/services/peer_id_resolver.dart';

class ServerHandshakeResolver implements PeerIdResolver {
  ServerHandshakeResolver({
    required this.signaling,
    required this.getMyPeerId,
    required this.getMyUserId,
  });

  final SignalingDatasource signaling;
  final Future<String> Function() getMyPeerId;
  final Future<String> Function() getMyUserId;

  @override
  Future<String> resolve(String userId) async {
    final myPeerId = await getMyPeerId();
    final myUserId = await getMyUserId();

    final completer = Completer<String>();
    late StreamSubscription sub;

    sub = signaling.incoming.listen((msg) {
      if (msg.senderId == userId &&
          msg.kind == SignalKind.handshakeResponse) {
        sub.cancel();
        if (!completer.isCompleted) {
          completer.complete(msg.senderPeerId);
        }
      }
    });

    await signaling.send(
      SignalMessage(
        senderId: myUserId,
        recipientId: userId,
        senderPeerId: myPeerId,
        recipientPeerId: '',
        kind: SignalKind.handshakeRequest,
        data: {},
      ),
    );

    try {
      return await completer.future.timeout(const Duration(seconds: 10));
    } finally {
      await sub.cancel();
    }
  }
}