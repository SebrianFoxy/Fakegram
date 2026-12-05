import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../../websocket/domain/repository/websocket_repository.dart';
import '../models/signal_message.dart';
import 'signaling_datasource.dart';

class WebSocketSignalingDatasource implements SignalingDatasource {
  WebSocketSignalingDatasource(this._ws) {
    debugPrint('[WS-Signaling] CREATED id=$_id');

    _wsSubscription = _ws.eventStream
        .where((event) => event.event == _eventName)
        .map((event) => SignalMessage.fromJson(event.data))
        .listen(
          (message) {
        if (_disposed) return;
        if (_incoming.isClosed) return;

        debugPrint(
          '[WS-Signaling][$_id]: ${message.kind} from ${message.senderId}',
        );

        _incoming.add(message);
      },
      onError: (error, stack) {
        debugPrint('[WS-Signaling][$_id] error: $error');
      },
    );
  }

  static const _eventName = 'p2p_signal';

  final WebSocketRepository _ws;

  final _incoming = StreamController<SignalMessage>.broadcast();

  late final StreamSubscription _wsSubscription;

  final String _id = DateTime.now().microsecondsSinceEpoch.toString();

  bool _disposed = false;

  @override
  Stream<SignalMessage> get incoming => _incoming.stream;

  @override
  Future<void> send(SignalMessage message) async {
    if (_disposed) return;
    await _ws.sendP2PSignal(message.toJson());
  }

  @override
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;

    await _wsSubscription.cancel();

    if (!_incoming.isClosed) {
      await _incoming.close();
    }
  }
}