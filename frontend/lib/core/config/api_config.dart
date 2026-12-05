import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

class ApiConfig {
  static String get baseUrl {
    if (kIsWeb) return 'http://127.0.0.1:8080/api/v1';
    if (Platform.isAndroid) return 'http://10.0.2.2:8080/api/v1';
    return 'http://127.0.0.1:8080/api/v1';
  }

  static String get wsBaseUrl {
    if (kIsWeb) return 'ws://127.0.0.1:8080/api/v1';
    if (Platform.isAndroid) return 'ws://10.0.2.2:8080/api/v1';
    return 'ws://127.0.0.1:8080/api/v1';
  }

  static String get bootstrapHost {
    if (kIsWeb) return '127.0.0.1';
    if (Platform.isAndroid) return '10.0.2.2';
    return '127.0.0.1';
  }

  static const int bootstrapPort = 33445;

  static String get bootstrapAddress => '$bootstrapHost:$bootstrapPort';

  static const String bootstrapPeerId =
      '0000000000000000000000000000000000000001';
}