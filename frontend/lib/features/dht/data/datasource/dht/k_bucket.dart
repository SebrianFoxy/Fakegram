import '../../../domain/entities/dht_peer.dart';

class BucketEntry {
  final DhtPeer peer;
  DateTime lastSeen;
  int failureCount;

  BucketEntry({
    required this.peer,
    DateTime? lastSeen,
    this.failureCount = 0,
  }) : lastSeen = lastSeen ?? DateTime.now();

  void touch() {
    lastSeen = DateTime.now();
    failureCount = 0;
  }

  void recordFailure() => failureCount++;

  bool get isDead => failureCount >= 3;
}

class KBucket {
  final int k;
  final BigInt rangeMin;
  final BigInt rangeMax;
  final List<BucketEntry> entries = [];
  final List<BucketEntry> replacementCache = [];
  DateTime lastRefresh;

  KBucket({
    required this.k,
    required this.rangeMin,
    required this.rangeMax,
  }) : lastRefresh = DateTime.now();

  int get size => entries.length;
  bool get isFull => entries.length >= k;
  List<DhtPeer> get peers => entries.map((e) => e.peer).toList();

  bool get needsRefresh =>
      DateTime.now().difference(lastRefresh) > const Duration(hours: 1);

  bool add(DhtPeer peer) {
    final idx = entries.indexWhere((e) => e.peer.peerId == peer.peerId);
    if (idx != -1) {
      entries.removeAt(idx);
      entries.add(BucketEntry(peer: peer));
      return true;
    }

    if (!isFull) {
      entries.add(BucketEntry(peer: peer));
      return true;
    }

    final deadIdx = entries.indexWhere((e) => e.isDead);
    if (deadIdx != -1) {
      entries.removeAt(deadIdx);
      entries.add(BucketEntry(peer: peer));
      return true;
    }

    replacementCache.removeWhere((e) => e.peer.peerId == peer.peerId);
    replacementCache.add(BucketEntry(peer: peer));
    if (replacementCache.length > k) {
      replacementCache.removeAt(0);
    }
    return false;
  }

  bool remove(String peerId) {
    final idx = entries.indexWhere((e) => e.peer.peerId == peerId);
    if (idx != -1) {
      entries.removeAt(idx);
      _promoteReplacement();
      return true;
    }
    replacementCache.removeWhere((e) => e.peer.peerId == peerId);
    return false;
  }

  void recordFailure(String peerId) {
    final idx = entries.indexWhere((e) => e.peer.peerId == peerId);
    if (idx == -1) return;
    entries[idx].recordFailure();
    if (entries[idx].isDead) {
      entries.removeAt(idx);
      _promoteReplacement();
    }
  }

  void touch(String peerId) {
    final idx = entries.indexWhere((e) => e.peer.peerId == peerId);
    if (idx == -1) return;
    final entry = entries.removeAt(idx);
    entry.touch();
    entries.add(entry);
  }

  void markRefreshed() => lastRefresh = DateTime.now();

  void _promoteReplacement() {
    if (replacementCache.isNotEmpty && !isFull) {
      entries.add(replacementCache.removeLast());
    }
  }
}