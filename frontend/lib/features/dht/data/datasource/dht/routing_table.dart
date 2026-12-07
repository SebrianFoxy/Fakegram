import '../../../domain/entities/dht_peer.dart';
import 'k_bucket.dart';
import 'kademlia.dart';

class RoutingTable {
  final String localId;
  final int k;
  final List<KBucket> _buckets = [];

  RoutingTable(this.localId, {this.k = 20}) {
    _buckets.add(KBucket(
      k: k,
      rangeMin: BigInt.zero,
      rangeMax: BigInt.two.pow(160),
    ));
  }

  int get size => _buckets.fold(0, (sum, b) => sum + b.size);
  List<DhtPeer> get allPeers => _buckets.expand((b) => b.peers).toList();

  bool add(DhtPeer peer) {
    if (peer.peerId == localId) return false;

    final bucket = _bucketFor(peer.peerId);
    final added = bucket.add(peer);

    if (!added && bucket.coversId(localId)) {
      _split(bucket);
      return add(peer);
    }

    return added;
  }

  bool remove(String peerId) => _bucketFor(peerId).remove(peerId);

  DhtPeer? find(String peerId) {
    final bucket = _bucketFor(peerId);
    try {
      return bucket.entries
          .firstWhere((e) => e.peer.peerId == peerId)
          .peer;
    } catch (_) {
      return null;
    }
  }

  List<DhtPeer> closest(String targetId, {int count = 20}) {
    final all = allPeers;
    all.sort((a, b) {
      final da = Kademlia.distance(targetId, a.peerId);
      final db = Kademlia.distance(targetId, b.peerId);
      return da.compareTo(db);
    });
    return all.take(count).toList();
  }

  void recordFailure(String peerId) => _bucketFor(peerId).recordFailure(peerId);
  void touch(String peerId) => _bucketFor(peerId).touch(peerId);

  List<KBucket> get staleBuckets => _buckets.where((b) => b.needsRefresh).toList();

  String randomIdInBucket(KBucket bucket) {
    final range = bucket.rangeMax - bucket.rangeMin;
    final offset = BigInt.from(DateTime.now().microsecondsSinceEpoch) % range;
    return (bucket.rangeMin + offset).toRadixString(16).padLeft(40, '0');
  }

  KBucket _bucketFor(String peerId) {
    for (final bucket in _buckets.reversed) {
      if (bucket.coversId(peerId)) return bucket;
    }
    return _buckets.last;
  }

  void _split(KBucket bucket) {
    final mid = (bucket.rangeMin + bucket.rangeMax) >> 1;
    final left = KBucket(k: k, rangeMin: bucket.rangeMin, rangeMax: mid);
    final right = KBucket(k: k, rangeMin: mid, rangeMax: bucket.rangeMax);

    for (final entry in [...bucket.entries, ...bucket.replacementCache]) {
      if (left.coversId(entry.peer.peerId)) {
        left.add(entry.peer);
      } else {
        right.add(entry.peer);
      }
    }

    final idx = _buckets.indexOf(bucket);
    _buckets
      ..removeAt(idx)
      ..insert(idx, right)
      ..insert(idx, left);
  }
}

extension on KBucket {
  bool coversId(String id) {
    final value = Kademlia.distance('0' * 40, id);
    return value >= rangeMin && value < rangeMax;
  }
}