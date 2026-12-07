import 'dart:async';
import 'package:fakegram/features/websocket/data/service/websocket_service.dart';
import 'package:fakegram/features/websocket/domain/entities/websocket_event_entity.dart';
import 'package:fakegram/features/websocket/domain/entities/websocket_message_entity.dart';
import 'package:fakegram/features/websocket/domain/repository/websocket_repository.dart';
import 'package:flutter/foundation.dart';
import '../../../../core/config/api_config.dart';
import '../../../auth/domain/services/token_service.dart';


class WebSocketRepositoryImpl implements WebSocketRepository {
  final WebSocketService _webSocketService;
  final TokenService _tokenService;

  final StreamController<WebSocketEventEntity> _eventController =
  StreamController<WebSocketEventEntity>.broadcast();

  final StreamController<bool> _connectionController =
  StreamController<bool>.broadcast();

  Timer? _reconnectTimer;
  int _reconnectAttempts = 0;

  static const _reconnectDelays = [
    Duration(seconds: 3),
    Duration(seconds: 5),
    Duration(seconds: 30),
  ];

  bool _connectionStatus = false;
  bool _isConnecting = false;
  bool _shouldAutoReconnect = true;

  bool _isUnauthorizedError(String error) {
    return error.contains('401') ||
        error.contains('Unauthorized') ||
        error.contains('Token') ||
        error.contains('token');
  }

  bool _isTokenExpiredError(dynamic error) {
    if (error is Map) {
      return error['code'] == 'token_expired';
    }
    if (error is String) {
      return error.contains('token_expired') ||
          error.contains('Token has expired');
    }
    return false;
  }

  static const Duration _connectionTimeout = Duration(seconds: 5);

  WebSocketRepositoryImpl({
    required WebSocketService webSocketService,
    required TokenService tokenService,
  })  : _webSocketService = webSocketService,
        _tokenService = tokenService {
    _setupListeners();
  }

  void _setupListeners() {
    _webSocketService.onEvent = (event) {
      _eventController.add(event);
    };

    _webSocketService.onConnected = () {
      if (kDebugMode) {
        print('WebSocketRepository: Connected callback');
      }
      _connectionStatus = true;
      _isConnecting = false;
      _connectionController.add(true);
    };

    _webSocketService.onDisconnected = () {
      if (kDebugMode) {
        print('WebSocketRepository: Disconnected callback');
      }
      _handleConnectionLost();
      _scheduleReconnect();
    };

    _webSocketService.onError = (error) {
      if (kDebugMode) {
        print('WebSocketRepository: Error callback: $error');
      }

      if (_isTokenExpiredError(error)) {
        if (kDebugMode) {
          print('WebSocketRepository: Token expired error detected');
        }
        _handleTokenExpired();
      } else if (_isUnauthorizedError(error)) {
        if (kDebugMode) {
          print('WebSocketRepository: 401 Unauthorized error detected');
        }
        _handleUnauthorizedError();
      }
    };
  }

  Future<void> _handleTokenExpired() async {
    if (kDebugMode) {
      print('WebSocketRepository: Handling token expired');
    }

    _shouldAutoReconnect = false;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;

    _handleConnectionLost();

    try {
      if (kDebugMode) {
        print('WebSocketRepository: Attempting to refresh token...');
      }

      await _tokenService.updateToken();

      if (kDebugMode) {
        print('WebSocketRepository: Token refreshed successfully, reconnecting...');
      }

      await Future.delayed(const Duration(milliseconds: 500));

      _shouldAutoReconnect = true;
      await connect();
    } catch (e) {
      if (kDebugMode) {
        print('WebSocketRepository: Error during token refresh: $e');
      }
      _shouldAutoReconnect = true;
      _scheduleReconnect();
    }
  }

  Future<void> _handleUnauthorizedError() async {
    if (kDebugMode) {
      print('WebSocketRepository: Handling unauthorized error');
    }

    _shouldAutoReconnect = false;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;

    _handleConnectionLost();

    try {
      if (kDebugMode) {
        print('WebSocketRepository: Attempting to refresh token...');
      }

      await _tokenService.updateToken();

      if (kDebugMode) {
        print('WebSocketRepository: Token refreshed successfully, reconnecting...');
      }

      await disconnect();
      await Future.delayed(const Duration(seconds: 1));

      _shouldAutoReconnect = true;
      await connect();
    } catch (e) {
      if (kDebugMode) {
        print('WebSocketRepository: Error during token refresh: $e');
      }
      _shouldAutoReconnect = true;
      _scheduleReconnect();
    }
  }

  void _handleConnectionLost() {
    if (_connectionStatus) {
      _connectionStatus = false;
      _isConnecting = false;
      _connectionController.add(false);
    }
  }

  @override
  Stream<WebSocketEventEntity> get eventStream => _eventController.stream;

  @override
  Stream<bool> get connectionStream => _connectionController.stream;

  @override
  Future<bool> get isConnected async => _connectionStatus;

  @override
  Future<void> connect() async {
    if (_isConnecting || _connectionStatus) {
      return;
    }

    _isConnecting = true;
    _shouldAutoReconnect = true;

    try {
      final token = await _tokenService.getAccessToken();
      if (token == null) {
        await disconnect();
        return;
      }

      String url;
      if (kIsWeb) {
        url = '${ApiConfig.wsBaseUrl}/ws-web?token=$token';
        debugPrint('WEB: Connecting to $url');
      } else {
        url = '${ApiConfig.wsBaseUrl}/ws';
        debugPrint('DESKTOP: Connecting to $url (token in Authorization header)');
      }

      await _webSocketService.connect(url, token).timeout(
        _connectionTimeout,
        onTimeout: () {
          throw TimeoutException('WebSocket connection timeout');
        },
      );

      _connectionStatus = true;
      _reconnectAttempts = 0;

      if (kDebugMode) {
        print('WebSocketRepository: Connection confirmed');
      }
    } on TimeoutException {
      if (kDebugMode) {
        print('WebSocketRepository: Connection timeout');
      }
      _handleConnectionLost();
      _scheduleReconnect();
    } catch (error) {
      if (kDebugMode) {
        print('WebSocketRepository: Connection failed: $error');
      }

      if (_isUnauthorizedError(error.toString())) {
        await _handleUnauthorizedError();
      } else {
        _handleConnectionLost();
        _scheduleReconnect();
      }
    } finally {
      _isConnecting = false;
    }
  }

  void _scheduleReconnect() {
    if (!_shouldAutoReconnect || _reconnectTimer != null) {
      return;
    }

    final delay = _nextReconnectDelay();
    _reconnectAttempts++;

    if (kDebugMode) {
      print('[WS] reconnect in ${delay.inSeconds}s (attempt $_reconnectAttempts)');
    }

    _reconnectTimer = Timer(delay, () async {
      _reconnectTimer = null;
      if (!_shouldAutoReconnect || _connectionStatus || _isConnecting) {
        return;
      }
      try {
        await connect();
      } catch (e) {
        if (kDebugMode) {
          print('WebSocketRepository: Auto-reconnect failed: $e');
        }
      }
    });
  }

  @override
  Future<void> disconnect() async {
    _shouldAutoReconnect = false;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _isConnecting = false;

    try {
      await _webSocketService.disconnect();
    } catch (e) {
      if (kDebugMode) {
        print('Error during disconnect: $e');
      }
    } finally {
      _handleConnectionLost();
    }
  }

  @override
  void sendTypingStart(String chatId) {
    if (_connectionStatus) {
      try {
        final message = WebSocketMessageEntity(
          type: 'typing_start',
          payload: {'chat_id': chatId},
        );
        _webSocketService.sendMessage(message);
      } catch (e) {
        if (kDebugMode) {
          print('Failed to send typing_start: $e');
        }
      }
    }
  }

  @override
  void sendTypingStop(String chatId) {
    if (_connectionStatus) {
      try {
        final message = WebSocketMessageEntity(
          type: 'typing_stop',
          payload: {'chat_id': chatId},
        );
        _webSocketService.sendMessage(message);
      } catch (e) {
        if (kDebugMode) {
          print('Failed to send typing_stop: $e');
        }
      }
    }
  }

  @override
  void sendMessageRead(String chatId, String messageId) {
    if (_connectionStatus) {
      try {
        final message = WebSocketMessageEntity(
          type: 'message_read',
          payload: {
            'chat_id': chatId,
            'last_read_message_id': messageId,
          },
        );
        _webSocketService.sendMessage(message);

        debugPrint('📤 Sent read receipt: chat=$chatId, message=$messageId');
      } catch (e) {
        debugPrint('Failed to send message_read: $e');
      }
    }
  }

  @override
  void sendMessageAllRead(String chatId) {
    if (_connectionStatus) {
      try {
        final message = WebSocketMessageEntity(
          type: 'message_read_all',
          payload: {
            'chat_id': chatId,
          },
        );
        _webSocketService.sendMessage(message);

        debugPrint('📤 Sent read receipt: chat=$chatId');
      } catch (e) {
        debugPrint('Failed to send message_read_all: $e');
      }
    }
  }

  @override
  Future<void> sendP2PSignal(Map<String, dynamic> payload) async {
    if (!_connectionStatus) {
      return;
    }

    try {
      final message = WebSocketMessageEntity(
        type: 'p2p_signal',
        payload: payload,
      );

      _webSocketService.sendMessage(message);

      debugPrint(
        '📡 Sent P2P signal: '
            '${payload['kind']} → ${payload['recipient_id']}',
      );
    } catch (e, stack) {
      if (kDebugMode) {
        print(
          '❌ Failed to send p2p_signal: $e',
        );
        print(stack);
      }

      rethrow;
    }
  }

  @override
  Future<void> triggerReconnect() async {
    debugPrint('[WS] manual reconnect triggered');

    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _reconnectAttempts = 0;

    if (_connectionStatus) return;

    await connect();
  }

  Duration _nextReconnectDelay() {
    final idx = _reconnectAttempts.clamp(0, _reconnectDelays.length - 1);
    return _reconnectDelays[idx];
  }

  void dispose() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _eventController.close();
    _connectionController.close();
  }
}