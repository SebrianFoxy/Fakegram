import 'dart:async';
import 'dart:convert';
import 'package:fakegram/features/dht/data/datasource/dht/routing_table.dart';
import 'package:flutter/foundation.dart';
import '../../../domain/entities/dht_peer.dart';
import '../../../domain/entities/dht_record.dart';
import '../../../domain/entities/dht_user_profile.dart';
import 'kademlia.dart';

typedef DhtRpcSender = Future<Map<String, dynamic>> Function(
    String targetPeerId,
    Map<String, dynamic> rpc, );

class DhtNetwork {
  DhtNetwork({
    required this.localPeerId,
    this.bucketSize = 20,
    this.alpha = 3,
    this.replicationFactor = 3,
    this.valueTtl = const Duration(hours: 24),
    this.rpcTimeout = const Duration(seconds: 5),
    this.maxLookupHops = 20,
  });

  final String localPeerId;
  final int bucketSize;
  final int alpha;
  final int replicationFactor;
  final Duration valueTtl;
  final Duration rpcTimeout;
  final int maxLookupHops;

  late final RoutingTable _routingTable = RoutingTable(localPeerId, k: bucketSize);

  final Map<String, DhtRecord> _store = {};

  DhtRpcSender? _sendRpc;

  Timer? _refreshTimer;
  Timer? _republishTimer;
  Timer? _expireTimer;
  bool _running = false;

  void setRpcTransport(DhtRpcSender fn) => _sendRpc = fn;

  Future<void> start() async {
    if (_running) return;
    _running = true;

    _refreshTimer = Timer.periodic(
      const Duration(hours: 1),
          (_) => _refreshBuckets(),
    );
    _republishTimer = Timer.periodic(
      const Duration(hours: 1),
          (_) => _republishRecords(),
    );
    _expireTimer = Timer.periodic(
      const Duration(minutes: 5),
          (_) => _expireRecords(),
    );

    debugPrint('[DHT] started. local=$localPeerId');
  }

  Future<void> bootstrap(List<DhtPeer> seeds) async {
    for (final seed in seeds) {
      _routingTable.add(seed);
    }
    try {
      await findPeer(localPeerId);
    } catch (_) {}
    debugPrint('[DHT Network] bootstrapped with ${seeds.length} seeds');
  }

  Future<void> stop() async {
    _refreshTimer?.cancel();
    _republishTimer?.cancel();
    _expireTimer?.cancel();
    _running = false;
  }

  Future<DhtPeer?> findPeer(String targetId) async {
    final local = _routingTable.find(targetId);
    if (local != null) return local;

    final result = await _iterativeLookup(targetId, findValue: false);
    return result['peer'] as DhtPeer?;
  }

  Future<DhtPeer?> findUser(String userId) async {
    final value = await get('user:$userId');
    if (value == null) return null;
    try {
      return DhtPeer.fromJson(jsonDecode(value) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> publishProfile(DhtUserProfile profile) async {
    await put(
      'user:${profile.userId}',
      jsonEncode(profile.toJson()),
    );
  }

  Future<void> put(String key, String value) async {
    final hashedKey = Kademlia.keyFromString(key);
    final record = DhtRecord(
      key: hashedKey,
      value: value,
      publisherId: localPeerId,
        expiresAt: DateTime.now().toUtc().add(valueTtl),
      sequence: DateTime.now().microsecondsSinceEpoch,
    );

    _store[hashedKey] = record;

    final closest = _routingTable.closest(
      hashedKey,
      count: replicationFactor,
    );

    await Future.wait(
      closest.map((p) => _sendRpcStore(p.peerId, record)),
      eagerError: false,
    );
  }

  Future<String?> get(String key) async {
    debugPrint('[DHT Network] get. Key: $key');
    final hashedKey = Kademlia.keyFromString(key);

    final local = _store[hashedKey];
    if (local != null && !local.isExpired) return local.value;

    final result = await _iterativeLookup(hashedKey, findValue: true);
    return result['value'] as String?;
  }

  Map<String, dynamic> handleRpc(String senderId, Map<String, dynamic> rpc) {
    _routingTable.touch(senderId);

    final type = rpc['type'] as String;
    switch (type) {
      case 'PING':
        return {'type': 'PONG', 'nodeId': localPeerId};
      case 'FIND_NODE':
        return _handleFindNode(rpc);
      case 'FIND_VALUE':
        return _handleFindValue(rpc);
      case 'STORE':
        return _handleStore(rpc);
      default:
        return {'error': 'Unknown RPC: $type'};
    }
  }

  int get peerCount => _routingTable.size;
  List<DhtPeer> get allPeers => _routingTable.allPeers;
  List<DhtPeer> closestKnown(String targetId, {int count = 20}) =>
      _routingTable.closest(targetId, count: count);
  void addPeer(DhtPeer peer) => _routingTable.add(peer);
  void removePeer(String peerId) => _routingTable.remove(peerId);
  void recordFailure(String peerId) => _routingTable.recordFailure(peerId);
  void touchPeer(String peerId) => _routingTable.touch(peerId);

  Map<String, dynamic> _handleFindNode(Map<String, dynamic> rpc) {
    final targetId = rpc['targetId'] as String;
    final closest = _routingTable.closest(targetId, count: bucketSize);
    return {
      'type': 'FOUND_NODES',
      'nodeId': localPeerId,
      'nodes': closest.map((p) => p.toJson()).toList(),
    };
  }

  Map<String, dynamic> _handleFindValue(Map<String, dynamic> rpc) {
    final key = rpc['key'] as String;
    final local = _store[key];
    if (local != null && !local.isExpired) {
      return {
        'type': 'FOUND_VALUE',
        'nodeId': localPeerId,
        'value': local.value,
      };
    }
    final closest = _routingTable.closest(key, count: bucketSize);
    return {
      'type': 'FOUND_NODES',
      'nodeId': localPeerId,
      'nodes': closest.map((p) => p.toJson()).toList(),
    };
  }

  Map<String, dynamic> _handleStore(Map<String, dynamic> rpc) {
    try {
      final record = DhtRecord.fromJson(rpc['record'] as Map<String, dynamic>);
      final existing = _store[record.key];
      if (existing == null || record.sequence > existing.sequence) {
        _store[record.key] = record;
      }
      return {'type': 'STORED', 'nodeId': localPeerId};
    } catch (e) {
      return {'type': 'ERROR', 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> _iterativeLookup(
      String targetId, {
        required bool findValue,
      }) async {
    final queried = <String>{};
    var closest = _routingTable.closest(targetId, count: alpha);
    var hops = 0;

    while (hops < maxLookupHops) {
      final toQuery = closest
          .where((p) => !queried.contains(p.peerId))
          .take(alpha)
          .toList();

      if (toQuery.isEmpty) break;
      hops++;

      final responses = await Future.wait(
        toQuery.map((peer) async {
          queried.add(peer.peerId);
          try {
            return await _sendRpcWithTimeout(
              peer.peerId,
              findValue
                  ? {'type': 'FIND_VALUE', 'key': targetId}
                  : {'type': 'FIND_NODE', 'targetId': targetId},
            );
          } catch (_) {
            _routingTable.recordFailure(peer.peerId);
            return null;
          }
        }),
        eagerError: false,
      );

      var converged = true;

      for (final response in responses) {
        if (response == null) continue;

        if (findValue && response['type'] == 'FOUND_VALUE') {
          return {'value': response['value'], 'hops': hops, 'peer': null};
        }

        if (response['nodes'] != null) {
          final nodes = (response['nodes'] as List)
              .map((n) => DhtPeer.fromJson(n as Map<String, dynamic>))
              .toList();

          for (final node in nodes) {
            if (!queried.contains(node.peerId)) {
              _routingTable.add(node);
              converged = false;
            }
            if (node.peerId == targetId) {
              return {'peer': node, 'hops': hops};
            }
          }
        }
      }

      if (converged) break;
      closest = _routingTable.closest(targetId, count: bucketSize);
    }

    return {'peer': null, 'value': null, 'hops': hops};
  }

  Future<void> _refreshBuckets() async {
    for (final bucket in _routingTable.staleBuckets) {
      final randomId = _routingTable.randomIdInBucket(bucket);
      try {
        await _iterativeLookup(randomId, findValue: false);
        bucket.markRefreshed();
      } catch (_) {}
    }
  }

  Future<void> _republishRecords() async {
    for (final record in _store.values.toList()) {
      if (!record.isExpired) {
        await put(record.key, record.value);
      }
    }
  }

  void _expireRecords() => _store.removeWhere((_, r) => r.isExpired);

  Future<Map<String, dynamic>> _sendRpcStore(
      String peerId,
      DhtRecord record) async {
    try {
      return await _sendRpcWithTimeout(
        peerId,
        {'type': 'STORE', 'record': record.toJson()},
      );
    } catch (_) {
      return {};
    }
  }

  Future<Map<String, dynamic>> _sendRpcWithTimeout(
      String peerId,
      Map<String, dynamic> rpc) async {
    final fn = _sendRpc;
    if (fn == null) return {};
    return fn(peerId, rpc).timeout(
      rpcTimeout,
      onTimeout: () => {'error': 'timeout'},
    );
  }
}