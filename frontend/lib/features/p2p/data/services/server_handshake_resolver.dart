import '../../domain/services/peer_id_resolver.dart';

class ServerHandshakeResolver implements PeerIdResolver {
  ServerHandshakeResolver(this._requestHandshake);

  final Future<String> Function(String userId) _requestHandshake;

  @override
  Future<String> resolve(String userId) => _requestHandshake(userId);
}