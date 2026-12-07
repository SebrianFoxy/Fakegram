import 'package:freezed_annotation/freezed_annotation.dart';
import '../entities/message_entity.dart';

part 'transport_events.freezed.dart';

@freezed
abstract class ReadReceipt with _$ReadReceipt {
  const factory ReadReceipt({
    required String chatId,
    required String userId,
    required String lastReadMessageId,
    required DateTime readAt,
    @Default(false) bool readAll,
  }) = _ReadReceipt;
}

@freezed
abstract class DeletedEvent with _$DeletedEvent {
  const factory DeletedEvent({
    required String chatId,
    required String messageId,
    required String deletedBy,
    @Default(false) bool confirm,
  }) = _DeletedEvent;
}

@freezed
abstract class EditedEvent with _$EditedEvent {
  const factory EditedEvent({
    required String chatId,
    required MessageEntity message,
    required String editedBy,
  }) = _EditedEvent;
}