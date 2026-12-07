abstract interface class ConnectionStrategy {
  String get name;
  Future<String> connect(String userId);
}