import 'package:freezed_annotation/freezed_annotation.dart';

part 'signal_message.freezed.dart';
part 'signal_message.g.dart';

enum SignalKind {
  offer,
  answer,
  ice,
  bye,
  handshakeRequest,
  handshakeResponse;

  static SignalKind fromString(String s) => SignalKind.values.byName(s);
}

@freezed
abstract class SignalMessage with _$SignalMessage {
  const factory SignalMessage({
    @JsonKey(name: 'sender_id') required String senderId,
    @JsonKey(name: 'recipient_id') required String recipientId,
    @JsonKey(name: 'sender_peer_id') required String senderPeerId,
    @JsonKey(name: 'recipient_peer_id') required String recipientPeerId,

    @JsonKey(fromJson: SignalKind.fromString) required SignalKind kind,
    required Map<String, dynamic> data,
  }) = _SignalMessage;

  factory SignalMessage.fromJson(Map<String, dynamic> json) =>
      _$SignalMessageFromJson(json);
}