import '../models/signal_message.dart';

abstract interface class SignalingDatasource {
  Stream<SignalMessage> get incoming;
  Future<void> send(SignalMessage message);
  Future<void> dispose();
}