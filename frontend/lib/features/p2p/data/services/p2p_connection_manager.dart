import 'package:flutter/cupertino.dart';
import '../../domain/services/connection_strategy.dart';

class P2PConnectionManager {
  P2PConnectionManager({required List<ConnectionStrategy> strategies})
      : _strategies = List.unmodifiable(strategies);

  final List<ConnectionStrategy> _strategies;

  Future<String> ensureConnected(String userId) async {
    Object? lastError;
    for (final strategy in _strategies) {
      try {
        debugPrint('[ConnectionManager] trying ${strategy.name} for $userId');
        final peerId = await strategy.connect(userId);
        debugPrint('[ConnectionManager] ${strategy.name} OK: $peerId');
        return peerId;
      } catch (e) {
        debugPrint('[ConnectionManager] ${strategy.name} failed: $e');
        lastError = e;
      }
    }
    throw StateError('All strategies failed for $userId: $lastError');
  }
}