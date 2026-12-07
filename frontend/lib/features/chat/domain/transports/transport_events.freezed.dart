// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transport_events.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReadReceipt {
  String get chatId;
  String get userId;
  String get lastReadMessageId;
  DateTime get readAt;
  bool get readAll;

  /// Create a copy of ReadReceipt
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReadReceiptCopyWith<ReadReceipt> get copyWith =>
      _$ReadReceiptCopyWithImpl<ReadReceipt>(this as ReadReceipt, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as ReadReceipt;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReadReceipt &&
            (identical(other.chatId, _this.chatId) ||
                other.chatId == _this.chatId) &&
            (identical(other.userId, _this.userId) ||
                other.userId == _this.userId) &&
            (identical(other.lastReadMessageId, _this.lastReadMessageId) ||
                other.lastReadMessageId == _this.lastReadMessageId) &&
            (identical(other.readAt, _this.readAt) ||
                other.readAt == _this.readAt) &&
            (identical(other.readAll, _this.readAll) ||
                other.readAll == _this.readAll));
  }

  @override
  int get hashCode {
    final _this = this as ReadReceipt;
    return Object.hash(runtimeType, _this.chatId, _this.userId,
        _this.lastReadMessageId, _this.readAt, _this.readAll);
  }

  @override
  String toString() {
    final _this = this as ReadReceipt;
    return 'ReadReceipt(chatId: ${_this.chatId}, userId: ${_this.userId}, lastReadMessageId: ${_this.lastReadMessageId}, readAt: ${_this.readAt}, readAll: ${_this.readAll})';
  }
}

/// @nodoc
abstract mixin class $ReadReceiptCopyWith<$Res> {
  factory $ReadReceiptCopyWith(
          ReadReceipt value, $Res Function(ReadReceipt) _then) =
      _$ReadReceiptCopyWithImpl;
  @useResult
  $Res call(
      {String chatId,
      String userId,
      String lastReadMessageId,
      DateTime readAt,
      bool readAll});
}

/// @nodoc
class _$ReadReceiptCopyWithImpl<$Res> implements $ReadReceiptCopyWith<$Res> {
  _$ReadReceiptCopyWithImpl(this._self, this._then);

  final ReadReceipt _self;
  final $Res Function(ReadReceipt) _then;

  /// Create a copy of ReadReceipt
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? chatId = null,
    Object? userId = null,
    Object? lastReadMessageId = null,
    Object? readAt = null,
    Object? readAll = null,
  }) {
    return _then(ReadReceipt(
      chatId: null == chatId
          ? _self.chatId
          : chatId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      lastReadMessageId: null == lastReadMessageId
          ? _self.lastReadMessageId
          : lastReadMessageId // ignore: cast_nullable_to_non_nullable
              as String,
      readAt: null == readAt
          ? _self.readAt
          : readAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      readAll: null == readAll
          ? _self.readAll
          : readAll // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [ReadReceipt].
extension ReadReceiptPatterns on ReadReceipt {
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
    TResult Function(_ReadReceipt value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReadReceipt() when $default != null:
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
    TResult Function(_ReadReceipt value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReadReceipt():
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
    TResult? Function(_ReadReceipt value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReadReceipt() when $default != null:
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
    TResult Function(String chatId, String userId, String lastReadMessageId,
            DateTime readAt, bool readAll)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReadReceipt() when $default != null:
        return $default(_that.chatId, _that.userId, _that.lastReadMessageId,
            _that.readAt, _that.readAll);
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
    TResult Function(String chatId, String userId, String lastReadMessageId,
            DateTime readAt, bool readAll)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReadReceipt():
        return $default(_that.chatId, _that.userId, _that.lastReadMessageId,
            _that.readAt, _that.readAll);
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
    TResult? Function(String chatId, String userId, String lastReadMessageId,
            DateTime readAt, bool readAll)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReadReceipt() when $default != null:
        return $default(_that.chatId, _that.userId, _that.lastReadMessageId,
            _that.readAt, _that.readAll);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReadReceipt implements ReadReceipt {
  const _ReadReceipt(
      {required this.chatId,
      required this.userId,
      required this.lastReadMessageId,
      required this.readAt,
      this.readAll = false});

  @override
  final String chatId;
  @override
  final String userId;
  @override
  final String lastReadMessageId;
  @override
  final DateTime readAt;
  @override
  @JsonKey()
  final bool readAll;

  /// Create a copy of ReadReceipt
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReadReceiptCopyWith<_ReadReceipt> get copyWith =>
      __$ReadReceiptCopyWithImpl<_ReadReceipt>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReadReceipt &&
            (identical(other.chatId, chatId) || other.chatId == chatId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.lastReadMessageId, lastReadMessageId) ||
                other.lastReadMessageId == lastReadMessageId) &&
            (identical(other.readAt, readAt) || other.readAt == readAt) &&
            (identical(other.readAll, readAll) || other.readAll == readAll));
  }

  @override
  int get hashCode {
    return Object.hash(
        runtimeType, chatId, userId, lastReadMessageId, readAt, readAll);
  }

  @override
  String toString() {
    return 'ReadReceipt(chatId: $chatId, userId: $userId, lastReadMessageId: $lastReadMessageId, readAt: $readAt, readAll: $readAll)';
  }
}

/// @nodoc
abstract mixin class _$ReadReceiptCopyWith<$Res>
    implements $ReadReceiptCopyWith<$Res> {
  factory _$ReadReceiptCopyWith(
          _ReadReceipt value, $Res Function(_ReadReceipt) _then) =
      __$ReadReceiptCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String chatId,
      String userId,
      String lastReadMessageId,
      DateTime readAt,
      bool readAll});
}

/// @nodoc
class __$ReadReceiptCopyWithImpl<$Res> implements _$ReadReceiptCopyWith<$Res> {
  __$ReadReceiptCopyWithImpl(this._self, this._then);

  final _ReadReceipt _self;
  final $Res Function(_ReadReceipt) _then;

  /// Create a copy of ReadReceipt
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? chatId = null,
    Object? userId = null,
    Object? lastReadMessageId = null,
    Object? readAt = null,
    Object? readAll = null,
  }) {
    return _then(_ReadReceipt(
      chatId: null == chatId
          ? _self.chatId
          : chatId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      lastReadMessageId: null == lastReadMessageId
          ? _self.lastReadMessageId
          : lastReadMessageId // ignore: cast_nullable_to_non_nullable
              as String,
      readAt: null == readAt
          ? _self.readAt
          : readAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      readAll: null == readAll
          ? _self.readAll
          : readAll // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
mixin _$DeletedEvent {
  String get chatId;
  String get messageId;
  String get deletedBy;
  bool get confirm;

  /// Create a copy of DeletedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeletedEventCopyWith<DeletedEvent> get copyWith =>
      _$DeletedEventCopyWithImpl<DeletedEvent>(
          this as DeletedEvent, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as DeletedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeletedEvent &&
            (identical(other.chatId, _this.chatId) ||
                other.chatId == _this.chatId) &&
            (identical(other.messageId, _this.messageId) ||
                other.messageId == _this.messageId) &&
            (identical(other.deletedBy, _this.deletedBy) ||
                other.deletedBy == _this.deletedBy) &&
            (identical(other.confirm, _this.confirm) ||
                other.confirm == _this.confirm));
  }

  @override
  int get hashCode {
    final _this = this as DeletedEvent;
    return Object.hash(runtimeType, _this.chatId, _this.messageId,
        _this.deletedBy, _this.confirm);
  }

  @override
  String toString() {
    final _this = this as DeletedEvent;
    return 'DeletedEvent(chatId: ${_this.chatId}, messageId: ${_this.messageId}, deletedBy: ${_this.deletedBy}, confirm: ${_this.confirm})';
  }
}

/// @nodoc
abstract mixin class $DeletedEventCopyWith<$Res> {
  factory $DeletedEventCopyWith(
          DeletedEvent value, $Res Function(DeletedEvent) _then) =
      _$DeletedEventCopyWithImpl;
  @useResult
  $Res call({String chatId, String messageId, String deletedBy, bool confirm});
}

/// @nodoc
class _$DeletedEventCopyWithImpl<$Res> implements $DeletedEventCopyWith<$Res> {
  _$DeletedEventCopyWithImpl(this._self, this._then);

  final DeletedEvent _self;
  final $Res Function(DeletedEvent) _then;

  /// Create a copy of DeletedEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? chatId = null,
    Object? messageId = null,
    Object? deletedBy = null,
    Object? confirm = null,
  }) {
    return _then(DeletedEvent(
      chatId: null == chatId
          ? _self.chatId
          : chatId // ignore: cast_nullable_to_non_nullable
              as String,
      messageId: null == messageId
          ? _self.messageId
          : messageId // ignore: cast_nullable_to_non_nullable
              as String,
      deletedBy: null == deletedBy
          ? _self.deletedBy
          : deletedBy // ignore: cast_nullable_to_non_nullable
              as String,
      confirm: null == confirm
          ? _self.confirm
          : confirm // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [DeletedEvent].
extension DeletedEventPatterns on DeletedEvent {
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
    TResult Function(_DeletedEvent value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DeletedEvent() when $default != null:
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
    TResult Function(_DeletedEvent value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DeletedEvent():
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
    TResult? Function(_DeletedEvent value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DeletedEvent() when $default != null:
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
            String chatId, String messageId, String deletedBy, bool confirm)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DeletedEvent() when $default != null:
        return $default(
            _that.chatId, _that.messageId, _that.deletedBy, _that.confirm);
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
            String chatId, String messageId, String deletedBy, bool confirm)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DeletedEvent():
        return $default(
            _that.chatId, _that.messageId, _that.deletedBy, _that.confirm);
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
            String chatId, String messageId, String deletedBy, bool confirm)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DeletedEvent() when $default != null:
        return $default(
            _that.chatId, _that.messageId, _that.deletedBy, _that.confirm);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _DeletedEvent implements DeletedEvent {
  const _DeletedEvent(
      {required this.chatId,
      required this.messageId,
      required this.deletedBy,
      this.confirm = false});

  @override
  final String chatId;
  @override
  final String messageId;
  @override
  final String deletedBy;
  @override
  @JsonKey()
  final bool confirm;

  /// Create a copy of DeletedEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeletedEventCopyWith<_DeletedEvent> get copyWith =>
      __$DeletedEventCopyWithImpl<_DeletedEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DeletedEvent &&
            (identical(other.chatId, chatId) || other.chatId == chatId) &&
            (identical(other.messageId, messageId) ||
                other.messageId == messageId) &&
            (identical(other.deletedBy, deletedBy) ||
                other.deletedBy == deletedBy) &&
            (identical(other.confirm, confirm) || other.confirm == confirm));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, chatId, messageId, deletedBy, confirm);
  }

  @override
  String toString() {
    return 'DeletedEvent(chatId: $chatId, messageId: $messageId, deletedBy: $deletedBy, confirm: $confirm)';
  }
}

/// @nodoc
abstract mixin class _$DeletedEventCopyWith<$Res>
    implements $DeletedEventCopyWith<$Res> {
  factory _$DeletedEventCopyWith(
          _DeletedEvent value, $Res Function(_DeletedEvent) _then) =
      __$DeletedEventCopyWithImpl;
  @override
  @useResult
  $Res call({String chatId, String messageId, String deletedBy, bool confirm});
}

/// @nodoc
class __$DeletedEventCopyWithImpl<$Res>
    implements _$DeletedEventCopyWith<$Res> {
  __$DeletedEventCopyWithImpl(this._self, this._then);

  final _DeletedEvent _self;
  final $Res Function(_DeletedEvent) _then;

  /// Create a copy of DeletedEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? chatId = null,
    Object? messageId = null,
    Object? deletedBy = null,
    Object? confirm = null,
  }) {
    return _then(_DeletedEvent(
      chatId: null == chatId
          ? _self.chatId
          : chatId // ignore: cast_nullable_to_non_nullable
              as String,
      messageId: null == messageId
          ? _self.messageId
          : messageId // ignore: cast_nullable_to_non_nullable
              as String,
      deletedBy: null == deletedBy
          ? _self.deletedBy
          : deletedBy // ignore: cast_nullable_to_non_nullable
              as String,
      confirm: null == confirm
          ? _self.confirm
          : confirm // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
mixin _$EditedEvent {
  String get chatId;
  MessageEntity get message;
  String get editedBy;

  /// Create a copy of EditedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EditedEventCopyWith<EditedEvent> get copyWith =>
      _$EditedEventCopyWithImpl<EditedEvent>(this as EditedEvent, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as EditedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EditedEvent &&
            (identical(other.chatId, _this.chatId) ||
                other.chatId == _this.chatId) &&
            (identical(other.message, _this.message) ||
                other.message == _this.message) &&
            (identical(other.editedBy, _this.editedBy) ||
                other.editedBy == _this.editedBy));
  }

  @override
  int get hashCode {
    final _this = this as EditedEvent;
    return Object.hash(
        runtimeType, _this.chatId, _this.message, _this.editedBy);
  }

  @override
  String toString() {
    final _this = this as EditedEvent;
    return 'EditedEvent(chatId: ${_this.chatId}, message: ${_this.message}, editedBy: ${_this.editedBy})';
  }
}

/// @nodoc
abstract mixin class $EditedEventCopyWith<$Res> {
  factory $EditedEventCopyWith(
          EditedEvent value, $Res Function(EditedEvent) _then) =
      _$EditedEventCopyWithImpl;
  @useResult
  $Res call({String chatId, MessageEntity message, String editedBy});

  $MessageEntityCopyWith<$Res> get message;
}

/// @nodoc
class _$EditedEventCopyWithImpl<$Res> implements $EditedEventCopyWith<$Res> {
  _$EditedEventCopyWithImpl(this._self, this._then);

  final EditedEvent _self;
  final $Res Function(EditedEvent) _then;

  /// Create a copy of EditedEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? chatId = null,
    Object? message = null,
    Object? editedBy = null,
  }) {
    return _then(EditedEvent(
      chatId: null == chatId
          ? _self.chatId
          : chatId // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as MessageEntity,
      editedBy: null == editedBy
          ? _self.editedBy
          : editedBy // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  /// Create a copy of EditedEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageEntityCopyWith<$Res> get message {
    return $MessageEntityCopyWith<$Res>(_self.message, (value) {
      return _then(_self.copyWith(message: value));
    });
  }
}

/// Adds pattern-matching-related methods to [EditedEvent].
extension EditedEventPatterns on EditedEvent {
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
    TResult Function(_EditedEvent value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EditedEvent() when $default != null:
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
    TResult Function(_EditedEvent value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditedEvent():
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
    TResult? Function(_EditedEvent value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditedEvent() when $default != null:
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
    TResult Function(String chatId, MessageEntity message, String editedBy)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EditedEvent() when $default != null:
        return $default(_that.chatId, _that.message, _that.editedBy);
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
    TResult Function(String chatId, MessageEntity message, String editedBy)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditedEvent():
        return $default(_that.chatId, _that.message, _that.editedBy);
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
    TResult? Function(String chatId, MessageEntity message, String editedBy)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditedEvent() when $default != null:
        return $default(_that.chatId, _that.message, _that.editedBy);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _EditedEvent implements EditedEvent {
  const _EditedEvent(
      {required this.chatId, required this.message, required this.editedBy});

  @override
  final String chatId;
  @override
  final MessageEntity message;
  @override
  final String editedBy;

  /// Create a copy of EditedEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EditedEventCopyWith<_EditedEvent> get copyWith =>
      __$EditedEventCopyWithImpl<_EditedEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EditedEvent &&
            (identical(other.chatId, chatId) || other.chatId == chatId) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.editedBy, editedBy) ||
                other.editedBy == editedBy));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, chatId, message, editedBy);
  }

  @override
  String toString() {
    return 'EditedEvent(chatId: $chatId, message: $message, editedBy: $editedBy)';
  }
}

/// @nodoc
abstract mixin class _$EditedEventCopyWith<$Res>
    implements $EditedEventCopyWith<$Res> {
  factory _$EditedEventCopyWith(
          _EditedEvent value, $Res Function(_EditedEvent) _then) =
      __$EditedEventCopyWithImpl;
  @override
  @useResult
  $Res call({String chatId, MessageEntity message, String editedBy});

  @override
  $MessageEntityCopyWith<$Res> get message;
}

/// @nodoc
class __$EditedEventCopyWithImpl<$Res> implements _$EditedEventCopyWith<$Res> {
  __$EditedEventCopyWithImpl(this._self, this._then);

  final _EditedEvent _self;
  final $Res Function(_EditedEvent) _then;

  /// Create a copy of EditedEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? chatId = null,
    Object? message = null,
    Object? editedBy = null,
  }) {
    return _then(_EditedEvent(
      chatId: null == chatId
          ? _self.chatId
          : chatId // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as MessageEntity,
      editedBy: null == editedBy
          ? _self.editedBy
          : editedBy // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  /// Create a copy of EditedEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageEntityCopyWith<$Res> get message {
    return $MessageEntityCopyWith<$Res>(_self.message, (value) {
      return _then(_self.copyWith(message: value));
    });
  }
}

// dart format on
