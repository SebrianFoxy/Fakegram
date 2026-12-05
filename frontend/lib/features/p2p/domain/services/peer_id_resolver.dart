abstract interface class PeerIdResolver {
  Future<String> resolve(String userId);
}