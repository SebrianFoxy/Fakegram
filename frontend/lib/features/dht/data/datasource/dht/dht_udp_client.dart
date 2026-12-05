import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';

class DhtUdpClient {
  DhtUdpClient({
    required this.serverHost,
    required this.serverPort,
  });

  final String serverHost;
  final int serverPort;

  RawDatagramSocket? _socket;
  StreamSubscription<RawSocketEvent>? _sub;
  bool _started = false;
  String? _myPeerId;

  final Map<String, Completer<Map<String, dynamic>>> _pending = {};

  final StreamController<Map<String, dynamic>> _relayIncoming =
  StreamController<Map<String, dynamic>>.broadcast();

  Stream<Map<String, dynamic>> get relayIncoming => _relayIncoming.stream;

  int get localPort => _socket?.port ?? 0;

  bool get isStarted => _started;

  Future<void> start({required String myPeerId}) async {
    debugPrint('[DHT/UDP] start: peerId=$myPeerId, started=$_started');
    if (_started && _myPeerId == myPeerId) return;

    if (_started && _myPeerId != myPeerId) {
      await _sub?.cancel();
      _socket?.close();
      _sub = null;
      _socket = null;
      _pending.clear();
    }

    _started = true;
    _myPeerId = myPeerId;

    _socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
    _sub = _socket!.listen(_onSocketEvent);

    debugPrint(
      '[DHT/UDP] bound to ${_socket!.port}, target $serverHost:$serverPort',
    );

    await _sendHello();
  }

  Future<void> _sendHello() async {
    debugPrint('[DHT/UDP] _sendHello: peerId=$_myPeerId');
    if (_socket == null || _myPeerId == null) return;

    final packet = <String, dynamic>{
      'type': 'hello',
      'peerId': _myPeerId,
      'udpPort': _socket!.port,
    };

    final bytes = Uint8List.fromList(utf8.encode(jsonEncode(packet)));
    final target = await _resolveTarget();

    _socket!.send(bytes, target, serverPort);

    debugPrint(
      '[DHT/UDP] HELLO sent: peerId=$_myPeerId, port=${_socket!.port}',
    );
  }

  void _onSocketEvent(RawSocketEvent event) {
    if (event != RawSocketEvent.read) return;

    final datagram = _socket?.receive();
    if (datagram == null) return;

    try {
      final text = utf8.decode(datagram.data);
      final packet = jsonDecode(text) as Map<String, dynamic>;
      final type = packet['type'] as String?;

      switch (type) {
        case 'response':
          _handleResponse(packet);
          break;
        case 'relay':
          _handleRelay(packet);
          break;
        default:
          debugPrint('[DHT/UDP] unknown packet type: $type');
      }
    } catch (e) {
      debugPrint('[DHT/UDP] parse error: $e');
    }
  }

  void _handleResponse(Map<String, dynamic> packet) {
    final id = packet['id'] as String?;
    final response = packet['response'] as Map<String, dynamic>?;

    if (id == null || response == null) return;

    final completer = _pending.remove(id);
    if (completer != null && !completer.isCompleted) {
      completer.complete(response);
    }
  }

  void _handleRelay(Map<String, dynamic> packet) {
    final from = packet['from'] as String?;
    final payload = packet['payload'] as Map<String, dynamic>?;

    if (from == null || payload == null) return;

    debugPrint('[DHT/UDP] relay from $from: ${payload['kind']}');

    if (!_relayIncoming.isClosed) {
      _relayIncoming.add({
        'from': from,
        'payload': payload,
      });
    }
  }

  Future<void> sendRelay({
    required String toPeerId,
    required Map<String, dynamic> payload,
  }) async {
    if (_socket == null || _myPeerId == null) {
      throw StateError('DhtUdpClient not started');
    }

    final packet = <String, dynamic>{
      'type': 'relay',
      'from': _myPeerId,
      'to': toPeerId,
      'payload': payload,
    };

    final bytes = Uint8List.fromList(utf8.encode(jsonEncode(packet)));
    final target = await _resolveTarget();

    _socket!.send(bytes, target, serverPort);

    debugPrint('[DHT/UDP] relay -> $toPeerId: ${payload['kind']}');
  }

  Future<Map<String, dynamic>> sendRpc({
    required String rpcType,
    Map<String, dynamic>? rpcData,
    Duration timeout = const Duration(seconds: 5),
  }) async {
    if (_socket == null || _myPeerId == null) {
      throw StateError('DhtUdpClient not started');
    }

    final id = 'udp_${DateTime.now().microsecondsSinceEpoch}';
    final completer = Completer<Map<String, dynamic>>();
    _pending[id] = completer;

    final packet = <String, dynamic>{
      'type': 'request',
      'id': id,
      'sender': _myPeerId,
      'rpc': {
        'type': rpcType,
        ...?rpcData,
      },
    };

    final bytes = Uint8List.fromList(utf8.encode(jsonEncode(packet)));
    final target = await _resolveTarget();

    _socket!.send(bytes, target, serverPort);

    try {
      return await completer.future.timeout(timeout);
    } finally {
      _pending.remove(id);
    }
  }

  Future<InternetAddress> _resolveTarget() async {
    final direct = InternetAddress.tryParse(serverHost);
    if (direct != null) return direct;

    final list = await InternetAddress.lookup(serverHost);
    if (list.isEmpty) {
      throw StateError('Cannot resolve $serverHost');
    }

    return list.first;
  }

  Future<void> dispose() async {
    await _sub?.cancel();
    _sub = null;

    _socket?.close();
    _socket = null;

    _pending.clear();

    if (!_relayIncoming.isClosed) {
      await _relayIncoming.close();
    }
  }
}