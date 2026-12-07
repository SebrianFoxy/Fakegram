// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'last_message_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LastMessageEntity {
  String get id;
  String get chatId;
  String get senderId;
  String get messageText;
  String get messageType;
  bool get isEdited;
  bool get isDeleted;
  DateTime get createdAt;

  /// Create a copy of LastMessageEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LastMessageEntityCopyWith<LastMessageEntity> get copyWith =>
      _$LastMessageEntityCopyWithImpl<LastMessageEntity>(
          this as LastMessageEntity, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as LastMessageEntity;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LastMessageEntity &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.chatId, _this.chatId) ||
                other.chatId == _this.chatId) &&
            (identical(other.senderId, _this.senderId) ||
                other.senderId == _this.senderId) &&
            (identical(other.messageText, _this.messageText) ||
                other.messageText == _this.messageText) &&
            (identical(other.messageType, _this.messageType) ||
                other.messageType == _this.messageType) &&
            (identical(other.isEdited, _this.isEdited) ||
                other.isEdited == _this.isEdited) &&
            (identical(other.isDeleted, _this.isDeleted) ||
                other.isDeleted == _this.isDeleted) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt));
  }

  @override
  int get hashCode {
    final _this = this as LastMessageEntity;
    return Object.hash(
        runtimeType,
        _this.id,
        _this.chatId,
        _this.senderId,
        _this.messageText,
        _this.messageType,
        _this.isEdited,
        _this.isDeleted,
        _this.createdAt);
  }

  @override
  String toString() {
    final _this = this as LastMessageEntity;
    return 'LastMessageEntity(id: ${_this.id}, chatId: ${_this.chatId}, senderId: ${_this.senderId}, messageText: ${_this.messageText}, messageType: ${_this.messageType}, isEdited: ${_this.isEdited}, isDeleted: ${_this.isDeleted}, createdAt: ${_this.createdAt})';
  }
}

/// @nodoc
abstract mixin class $LastMessageEntityCopyWith<$Res> {
  factory $LastMessageEntityCopyWith(
          LastMessageEntity value, $Res Function(LastMessageEntity) _then) =
      _$LastMessageEntityCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String chatId,
      String senderId,
      String messageText,
      String messageType,
      bool isEdited,
      bool isDeleted,
      DateTime createdAt});
}

/// @nodoc
class _$LastMessageEntityCopyWithImpl<$Res>
    implements $LastMessageEntityCopyWith<$Res> {
  _$LastMessageEntityCopyWithImpl(this._self, this._then);

  final LastMessageEntity _self;
  final $Res Function(LastMessageEntity) _then;

  /// Create a copy of LastMessageEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? chatId = null,
    Object? senderId = null,
    Object? messageText = null,
    Object? messageType = null,
    Object? isEdited = null,
    Object? isDeleted = null,
    Object? createdAt = null,
  }) {
    return _then(LastMessageEntity(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      chatId: null == chatId
          ? _self.chatId
          : chatId // ignore: cast_nullable_to_non_nullable
              as String,
      senderId: null == senderId
          ? _self.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as String,
      messageText: null == messageText
          ? _self.messageText
          : messageText // ignore: cast_nullable_to_non_nullable
              as String,
      messageType: null == messageType
          ? _self.messageType
          : messageType // ignore: cast_nullable_to_non_nullable
              as String,
      isEdited: null == isEdited
          ? _self.isEdited
          : isEdited // ignore: cast_nullable_to_non_nullable
              as bool,
      isDeleted: null == isDeleted
          ? _self.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [LastMessageEntity].
extension LastMessageEntityPatterns on LastMessageEntity {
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
    TResult Function(_LastMessageEntity value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LastMessageEntity() when $default != null:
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
    TResult Function(_LastMessageEntity value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LastMessageEntity():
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
    TResult? Function(_LastMessageEntity value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LastMessageEntity() when $default != null:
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
            String id,
            String chatId,
            String senderId,
            String messageText,
            String messageType,
            bool isEdited,
            bool isDeleted,
            DateTime createdAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LastMessageEntity() when $default != null:
        return $default(
            _that.id,
            _that.chatId,
            _that.senderId,
            _that.messageText,
            _that.messageType,
            _that.isEdited,
            _that.isDeleted,
            _that.createdAt);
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
            String id,
            String chatId,
            String senderId,
            String messageText,
            String messageType,
            bool isEdited,
            bool isDeleted,
            DateTime createdAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LastMessageEntity():
        return $default(
            _that.id,
            _that.chatId,
            _that.senderId,
            _that.messageText,
            _that.messageType,
            _that.isEdited,
            _that.isDeleted,
            _that.createdAt);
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
            String id,
            String chatId,
            String senderId,
            String messageText,
            String messageType,
            bool isEdited,
            bool isDeleted,
            DateTime createdAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LastMessageEntity() when $default != null:
        return $default(
            _that.id,
            _that.chatId,
            _that.senderId,
            _that.messageText,
            _that.messageType,
            _that.isEdited,
            _that.isDeleted,
            _that.createdAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _LastMessageEntity extends LastMessageEntity {
  const _LastMessageEntity(
      {required this.id,
      required this.chatId,
      required this.senderId,
      required this.messageText,
      required this.messageType,
      required this.isEdited,
      required this.isDeleted,
      required this.createdAt})
      : super._();

  @override
  final String id;
  @override
  final String chatId;
  @override
  final String senderId;
  @override
  final String messageText;
  @override
  final String messageType;
  @override
  final bool isEdited;
  @override
  final bool isDeleted;
  @override
  final DateTime createdAt;

  /// Create a copy of LastMessageEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LastMessageEntityCopyWith<_LastMessageEntity> get copyWith =>
      __$LastMessageEntityCopyWithImpl<_LastMessageEntity>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LastMessageEntity &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.chatId, chatId) || other.chatId == chatId) &&
            (identical(other.senderId, senderId) ||
                other.senderId == senderId) &&
            (identical(other.messageText, messageText) ||
                other.messageText == messageText) &&
            (identical(other.messageType, messageType) ||
                other.messageType == messageType) &&
            (identical(other.isEdited, isEdited) ||
                other.isEdited == isEdited) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, id, chatId, senderId, messageText,
        messageType, isEdited, isDeleted, createdAt);
  }

  @override
  String toString() {
    return 'LastMessageEntity(id: $id, chatId: $chatId, senderId: $senderId, messageText: $messageText, messageType: $messageType, isEdited: $isEdited, isDeleted: $isDeleted, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$LastMessageEntityCopyWith<$Res>
    implements $LastMessageEntityCopyWith<$Res> {
  factory _$LastMessageEntityCopyWith(
          _LastMessageEntity value, $Res Function(_LastMessageEntity) _then) =
      __$LastMessageEntityCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String chatId,
      String senderId,
      String messageText,
      String messageType,
      bool isEdited,
      bool isDeleted,
      DateTime createdAt});
}

/// @nodoc
class __$LastMessageEntityCopyWithImpl<$Res>
    implements _$LastMessageEntityCopyWith<$Res> {
  __$LastMessageEntityCopyWithImpl(this._self, this._then);

  final _LastMessageEntity _self;
  final $Res Function(_LastMessageEntity) _then;

  /// Create a copy of LastMessageEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? chatId = null,
    Object? senderId = null,
    Object? messageText = null,
    Object? messageType = null,
    Object? isEdited = null,
    Object? isDeleted = null,
    Object? createdAt = null,
  }) {
    return _then(_LastMessageEntity(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      chatId: null == chatId
          ? _self.chatId
          : chatId // ignore: cast_nullable_to_non_nullable
              as String,
      senderId: null == senderId
          ? _self.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as String,
      messageText: null == messageText
          ? _self.messageText
          : messageText // ignore: cast_nullable_to_non_nullable
              as String,
      messageType: null == messageType
          ? _self.messageType
          : messageType // ignore: cast_nullable_to_non_nullable
              as String,
      isEdited: null == isEdited
          ? _self.isEdited
          : isEdited // ignore: cast_nullable_to_non_nullable
              as bool,
      isDeleted: null == isDeleted
          ? _self.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
