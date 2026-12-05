// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageRequestDTO {
  @JsonKey(name: 'chat_id')
  String get chatId;
  @JsonKey(name: 'message_text')
  String get message;
  @JsonKey(name: 'message_type')
  String get messageType;
  @JsonKey(name: 'receiver_id')
  String? get receiverId;
  @JsonKey(name: 'reply_to_message_id', defaultValue: '')
  String get replyToMessageId;

  /// Create a copy of MessageRequestDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageRequestDTOCopyWith<MessageRequestDTO> get copyWith =>
      _$MessageRequestDTOCopyWithImpl<MessageRequestDTO>(
          this as MessageRequestDTO, _$identity);

  /// Serializes this MessageRequestDTO to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as MessageRequestDTO;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageRequestDTO &&
            (identical(other.chatId, _this.chatId) ||
                other.chatId == _this.chatId) &&
            (identical(other.message, _this.message) ||
                other.message == _this.message) &&
            (identical(other.messageType, _this.messageType) ||
                other.messageType == _this.messageType) &&
            (identical(other.receiverId, _this.receiverId) ||
                other.receiverId == _this.receiverId) &&
            (identical(other.replyToMessageId, _this.replyToMessageId) ||
                other.replyToMessageId == _this.replyToMessageId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as MessageRequestDTO;
    return Object.hash(runtimeType, _this.chatId, _this.message,
        _this.messageType, _this.receiverId, _this.replyToMessageId);
  }

  @override
  String toString() {
    final _this = this as MessageRequestDTO;
    return 'MessageRequestDTO(chatId: ${_this.chatId}, message: ${_this.message}, messageType: ${_this.messageType}, receiverId: ${_this.receiverId}, replyToMessageId: ${_this.replyToMessageId})';
  }
}

/// @nodoc
abstract mixin class $MessageRequestDTOCopyWith<$Res> {
  factory $MessageRequestDTOCopyWith(
          MessageRequestDTO value, $Res Function(MessageRequestDTO) _then) =
      _$MessageRequestDTOCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'chat_id') String chatId,
      @JsonKey(name: 'message_text') String message,
      @JsonKey(name: 'message_type') String messageType,
      @JsonKey(name: 'receiver_id') String? receiverId,
      @JsonKey(name: 'reply_to_message_id', defaultValue: '')
      String replyToMessageId});
}

/// @nodoc
class _$MessageRequestDTOCopyWithImpl<$Res>
    implements $MessageRequestDTOCopyWith<$Res> {
  _$MessageRequestDTOCopyWithImpl(this._self, this._then);

  final MessageRequestDTO _self;
  final $Res Function(MessageRequestDTO) _then;

  /// Create a copy of MessageRequestDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? chatId = null,
    Object? message = null,
    Object? messageType = null,
    Object? receiverId = freezed,
    Object? replyToMessageId = null,
  }) {
    return _then(MessageRequestDTO(
      chatId: null == chatId
          ? _self.chatId
          : chatId // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      messageType: null == messageType
          ? _self.messageType
          : messageType // ignore: cast_nullable_to_non_nullable
              as String,
      receiverId: freezed == receiverId
          ? _self.receiverId
          : receiverId // ignore: cast_nullable_to_non_nullable
              as String?,
      replyToMessageId: null == replyToMessageId
          ? _self.replyToMessageId
          : replyToMessageId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [MessageRequestDTO].
extension MessageRequestDTOPatterns on MessageRequestDTO {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_MessageRequestDTO value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MessageRequestDTO() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_MessageRequestDTO value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MessageRequestDTO():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_MessageRequestDTO value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MessageRequestDTO() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: 'chat_id') String chatId,
            @JsonKey(name: 'message_text') String message,
            @JsonKey(name: 'message_type') String messageType,
            @JsonKey(name: 'receiver_id') String? receiverId,
            @JsonKey(name: 'reply_to_message_id', defaultValue: '')
            String replyToMessageId)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MessageRequestDTO() when $default != null:
        return $default(_that.chatId, _that.message, _that.messageType,
            _that.receiverId, _that.replyToMessageId);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: 'chat_id') String chatId,
            @JsonKey(name: 'message_text') String message,
            @JsonKey(name: 'message_type') String messageType,
            @JsonKey(name: 'receiver_id') String? receiverId,
            @JsonKey(name: 'reply_to_message_id', defaultValue: '')
            String replyToMessageId)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MessageRequestDTO():
        return $default(_that.chatId, _that.message, _that.messageType,
            _that.receiverId, _that.replyToMessageId);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            @JsonKey(name: 'chat_id') String chatId,
            @JsonKey(name: 'message_text') String message,
            @JsonKey(name: 'message_type') String messageType,
            @JsonKey(name: 'receiver_id') String? receiverId,
            @JsonKey(name: 'reply_to_message_id', defaultValue: '')
            String replyToMessageId)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MessageRequestDTO() when $default != null:
        return $default(_that.chatId, _that.message, _that.messageType,
            _that.receiverId, _that.replyToMessageId);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MessageRequestDTO implements MessageRequestDTO {
  const _MessageRequestDTO(
      {@JsonKey(name: 'chat_id') required this.chatId,
      @JsonKey(name: 'message_text') required this.message,
      @JsonKey(name: 'message_type') required this.messageType,
      @JsonKey(name: 'receiver_id') this.receiverId,
      @JsonKey(name: 'reply_to_message_id', defaultValue: '')
      required this.replyToMessageId});
  factory _MessageRequestDTO.fromJson(Map<String, dynamic> json) =>
      _$MessageRequestDTOFromJson(json);

  @override
  @JsonKey(name: 'chat_id')
  final String chatId;
  @override
  @JsonKey(name: 'message_text')
  final String message;
  @override
  @JsonKey(name: 'message_type')
  final String messageType;
  @override
  @JsonKey(name: 'receiver_id')
  final String? receiverId;
  @override
  @JsonKey(name: 'reply_to_message_id', defaultValue: '')
  final String replyToMessageId;

  /// Create a copy of MessageRequestDTO
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MessageRequestDTOCopyWith<_MessageRequestDTO> get copyWith =>
      __$MessageRequestDTOCopyWithImpl<_MessageRequestDTO>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MessageRequestDTOToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MessageRequestDTO &&
            (identical(other.chatId, chatId) || other.chatId == chatId) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.messageType, messageType) ||
                other.messageType == messageType) &&
            (identical(other.receiverId, receiverId) ||
                other.receiverId == receiverId) &&
            (identical(other.replyToMessageId, replyToMessageId) ||
                other.replyToMessageId == replyToMessageId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, chatId, message, messageType, receiverId,
        replyToMessageId);
  }

  @override
  String toString() {
    return 'MessageRequestDTO(chatId: $chatId, message: $message, messageType: $messageType, receiverId: $receiverId, replyToMessageId: $replyToMessageId)';
  }
}

/// @nodoc
abstract mixin class _$MessageRequestDTOCopyWith<$Res>
    implements $MessageRequestDTOCopyWith<$Res> {
  factory _$MessageRequestDTOCopyWith(
          _MessageRequestDTO value, $Res Function(_MessageRequestDTO) _then) =
      __$MessageRequestDTOCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'chat_id') String chatId,
      @JsonKey(name: 'message_text') String message,
      @JsonKey(name: 'message_type') String messageType,
      @JsonKey(name: 'receiver_id') String? receiverId,
      @JsonKey(name: 'reply_to_message_id', defaultValue: '')
      String replyToMessageId});
}

/// @nodoc
class __$MessageRequestDTOCopyWithImpl<$Res>
    implements _$MessageRequestDTOCopyWith<$Res> {
  __$MessageRequestDTOCopyWithImpl(this._self, this._then);

  final _MessageRequestDTO _self;
  final $Res Function(_MessageRequestDTO) _then;

  /// Create a copy of MessageRequestDTO
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? chatId = null,
    Object? message = null,
    Object? messageType = null,
    Object? receiverId = freezed,
    Object? replyToMessageId = null,
  }) {
    return _then(_MessageRequestDTO(
      chatId: null == chatId
          ? _self.chatId
          : chatId // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      messageType: null == messageType
          ? _self.messageType
          : messageType // ignore: cast_nullable_to_non_nullable
              as String,
      receiverId: freezed == receiverId
          ? _self.receiverId
          : receiverId // ignore: cast_nullable_to_non_nullable
              as String?,
      replyToMessageId: null == replyToMessageId
          ? _self.replyToMessageId
          : replyToMessageId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
