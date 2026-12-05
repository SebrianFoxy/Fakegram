// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signal_message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SignalMessage _$SignalMessageFromJson(Map<String, dynamic> json) =>
    _SignalMessage(
      senderId: json['sender_id'] as String,
      recipientId: json['recipient_id'] as String,
      senderPeerId: json['sender_peer_id'] as String,
      recipientPeerId: json['recipient_peer_id'] as String,
      kind: SignalKind.fromString(json['kind'] as String),
      data: json['data'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$SignalMessageToJson(_SignalMessage instance) =>
    <String, dynamic>{
      'sender_id': instance.senderId,
      'recipient_id': instance.recipientId,
      'sender_peer_id': instance.senderPeerId,
      'recipient_peer_id': instance.recipientPeerId,
      'kind': _$SignalKindEnumMap[instance.kind]!,
      'data': instance.data,
    };

const _$SignalKindEnumMap = {
  SignalKind.offer: 'offer',
  SignalKind.answer: 'answer',
  SignalKind.ice: 'ice',
  SignalKind.bye: 'bye',
  SignalKind.handshakeRequest: 'handshakeRequest',
  SignalKind.handshakeResponse: 'handshakeResponse',
};
