// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pagination_messages_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaginationMessagesEntity {
  List<MessageEntity> get messages;
  int get count;
  int get totalUnread;
  bool get hasMoreOlder;
  bool get hasMoreNewer;
  DateTime? get firstMsgTime;
  DateTime? get lastMsgTime;
  String? get olderCursor;
  String? get newerCursor;

  /// Create a copy of PaginationMessagesEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PaginationMessagesEntityCopyWith<PaginationMessagesEntity> get copyWith =>
      _$PaginationMessagesEntityCopyWithImpl<PaginationMessagesEntity>(
          this as PaginationMessagesEntity, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as PaginationMessagesEntity;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PaginationMessagesEntity &&
            const DeepCollectionEquality()
                .equals(other.messages, _this.messages) &&
            (identical(other.count, _this.count) ||
                other.count == _this.count) &&
            (identical(other.totalUnread, _this.totalUnread) ||
                other.totalUnread == _this.totalUnread) &&
            (identical(other.hasMoreOlder, _this.hasMoreOlder) ||
                other.hasMoreOlder == _this.hasMoreOlder) &&
            (identical(other.hasMoreNewer, _this.hasMoreNewer) ||
                other.hasMoreNewer == _this.hasMoreNewer) &&
            (identical(other.firstMsgTime, _this.firstMsgTime) ||
                other.firstMsgTime == _this.firstMsgTime) &&
            (identical(other.lastMsgTime, _this.lastMsgTime) ||
                other.lastMsgTime == _this.lastMsgTime) &&
            (identical(other.olderCursor, _this.olderCursor) ||
                other.olderCursor == _this.olderCursor) &&
            (identical(other.newerCursor, _this.newerCursor) ||
                other.newerCursor == _this.newerCursor));
  }

  @override
  int get hashCode {
    final _this = this as PaginationMessagesEntity;
    return Object.hash(
        runtimeType,
        const DeepCollectionEquality().hash(_this.messages),
        _this.count,
        _this.totalUnread,
        _this.hasMoreOlder,
        _this.hasMoreNewer,
        _this.firstMsgTime,
        _this.lastMsgTime,
        _this.olderCursor,
        _this.newerCursor);
  }

  @override
  String toString() {
    final _this = this as PaginationMessagesEntity;
    return 'PaginationMessagesEntity(messages: ${_this.messages}, count: ${_this.count}, totalUnread: ${_this.totalUnread}, hasMoreOlder: ${_this.hasMoreOlder}, hasMoreNewer: ${_this.hasMoreNewer}, firstMsgTime: ${_this.firstMsgTime}, lastMsgTime: ${_this.lastMsgTime}, olderCursor: ${_this.olderCursor}, newerCursor: ${_this.newerCursor})';
  }
}

/// @nodoc
abstract mixin class $PaginationMessagesEntityCopyWith<$Res> {
  factory $PaginationMessagesEntityCopyWith(PaginationMessagesEntity value,
          $Res Function(PaginationMessagesEntity) _then) =
      _$PaginationMessagesEntityCopyWithImpl;
  @useResult
  $Res call(
      {List<MessageEntity> messages,
      int count,
      int totalUnread,
      bool hasMoreOlder,
      bool hasMoreNewer,
      DateTime? firstMsgTime,
      DateTime? lastMsgTime,
      String? olderCursor,
      String? newerCursor});
}

/// @nodoc
class _$PaginationMessagesEntityCopyWithImpl<$Res>
    implements $PaginationMessagesEntityCopyWith<$Res> {
  _$PaginationMessagesEntityCopyWithImpl(this._self, this._then);

  final PaginationMessagesEntity _self;
  final $Res Function(PaginationMessagesEntity) _then;

  /// Create a copy of PaginationMessagesEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? messages = null,
    Object? count = null,
    Object? totalUnread = null,
    Object? hasMoreOlder = null,
    Object? hasMoreNewer = null,
    Object? firstMsgTime = freezed,
    Object? lastMsgTime = freezed,
    Object? olderCursor = freezed,
    Object? newerCursor = freezed,
  }) {
    return _then(PaginationMessagesEntity(
      messages: null == messages
          ? _self.messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<MessageEntity>,
      count: null == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      totalUnread: null == totalUnread
          ? _self.totalUnread
          : totalUnread // ignore: cast_nullable_to_non_nullable
              as int,
      hasMoreOlder: null == hasMoreOlder
          ? _self.hasMoreOlder
          : hasMoreOlder // ignore: cast_nullable_to_non_nullable
              as bool,
      hasMoreNewer: null == hasMoreNewer
          ? _self.hasMoreNewer
          : hasMoreNewer // ignore: cast_nullable_to_non_nullable
              as bool,
      firstMsgTime: freezed == firstMsgTime
          ? _self.firstMsgTime
          : firstMsgTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastMsgTime: freezed == lastMsgTime
          ? _self.lastMsgTime
          : lastMsgTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      olderCursor: freezed == olderCursor
          ? _self.olderCursor
          : olderCursor // ignore: cast_nullable_to_non_nullable
              as String?,
      newerCursor: freezed == newerCursor
          ? _self.newerCursor
          : newerCursor // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PaginationMessagesEntity].
extension PaginationMessagesEntityPatterns on PaginationMessagesEntity {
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
    TResult Function(_PaginationMessagesEntity value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PaginationMessagesEntity() when $default != null:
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
    TResult Function(_PaginationMessagesEntity value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PaginationMessagesEntity():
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
    TResult? Function(_PaginationMessagesEntity value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PaginationMessagesEntity() when $default != null:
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
            List<MessageEntity> messages,
            int count,
            int totalUnread,
            bool hasMoreOlder,
            bool hasMoreNewer,
            DateTime? firstMsgTime,
            DateTime? lastMsgTime,
            String? olderCursor,
            String? newerCursor)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PaginationMessagesEntity() when $default != null:
        return $default(
            _that.messages,
            _that.count,
            _that.totalUnread,
            _that.hasMoreOlder,
            _that.hasMoreNewer,
            _that.firstMsgTime,
            _that.lastMsgTime,
            _that.olderCursor,
            _that.newerCursor);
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
            List<MessageEntity> messages,
            int count,
            int totalUnread,
            bool hasMoreOlder,
            bool hasMoreNewer,
            DateTime? firstMsgTime,
            DateTime? lastMsgTime,
            String? olderCursor,
            String? newerCursor)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PaginationMessagesEntity():
        return $default(
            _that.messages,
            _that.count,
            _that.totalUnread,
            _that.hasMoreOlder,
            _that.hasMoreNewer,
            _that.firstMsgTime,
            _that.lastMsgTime,
            _that.olderCursor,
            _that.newerCursor);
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
            List<MessageEntity> messages,
            int count,
            int totalUnread,
            bool hasMoreOlder,
            bool hasMoreNewer,
            DateTime? firstMsgTime,
            DateTime? lastMsgTime,
            String? olderCursor,
            String? newerCursor)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PaginationMessagesEntity() when $default != null:
        return $default(
            _that.messages,
            _that.count,
            _that.totalUnread,
            _that.hasMoreOlder,
            _that.hasMoreNewer,
            _that.firstMsgTime,
            _that.lastMsgTime,
            _that.olderCursor,
            _that.newerCursor);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PaginationMessagesEntity extends PaginationMessagesEntity {
  const _PaginationMessagesEntity(
      {required List<MessageEntity> messages,
      required this.count,
      required this.totalUnread,
      required this.hasMoreOlder,
      required this.hasMoreNewer,
      this.firstMsgTime,
      this.lastMsgTime,
      this.olderCursor,
      this.newerCursor})
      : _messages = messages,
        super._();

  final List<MessageEntity> _messages;
  @override
  List<MessageEntity> get messages {
    if (_messages is EqualUnmodifiableListView) return _messages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_messages);
  }

  @override
  final int count;
  @override
  final int totalUnread;
  @override
  final bool hasMoreOlder;
  @override
  final bool hasMoreNewer;
  @override
  final DateTime? firstMsgTime;
  @override
  final DateTime? lastMsgTime;
  @override
  final String? olderCursor;
  @override
  final String? newerCursor;

  /// Create a copy of PaginationMessagesEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PaginationMessagesEntityCopyWith<_PaginationMessagesEntity> get copyWith =>
      __$PaginationMessagesEntityCopyWithImpl<_PaginationMessagesEntity>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PaginationMessagesEntity &&
            const DeepCollectionEquality().equals(other.messages, _messages) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.totalUnread, totalUnread) ||
                other.totalUnread == totalUnread) &&
            (identical(other.hasMoreOlder, hasMoreOlder) ||
                other.hasMoreOlder == hasMoreOlder) &&
            (identical(other.hasMoreNewer, hasMoreNewer) ||
                other.hasMoreNewer == hasMoreNewer) &&
            (identical(other.firstMsgTime, firstMsgTime) ||
                other.firstMsgTime == firstMsgTime) &&
            (identical(other.lastMsgTime, lastMsgTime) ||
                other.lastMsgTime == lastMsgTime) &&
            (identical(other.olderCursor, olderCursor) ||
                other.olderCursor == olderCursor) &&
            (identical(other.newerCursor, newerCursor) ||
                other.newerCursor == newerCursor));
  }

  @override
  int get hashCode {
    return Object.hash(
        runtimeType,
        const DeepCollectionEquality().hash(_messages),
        count,
        totalUnread,
        hasMoreOlder,
        hasMoreNewer,
        firstMsgTime,
        lastMsgTime,
        olderCursor,
        newerCursor);
  }

  @override
  String toString() {
    return 'PaginationMessagesEntity(messages: $messages, count: $count, totalUnread: $totalUnread, hasMoreOlder: $hasMoreOlder, hasMoreNewer: $hasMoreNewer, firstMsgTime: $firstMsgTime, lastMsgTime: $lastMsgTime, olderCursor: $olderCursor, newerCursor: $newerCursor)';
  }
}

/// @nodoc
abstract mixin class _$PaginationMessagesEntityCopyWith<$Res>
    implements $PaginationMessagesEntityCopyWith<$Res> {
  factory _$PaginationMessagesEntityCopyWith(_PaginationMessagesEntity value,
          $Res Function(_PaginationMessagesEntity) _then) =
      __$PaginationMessagesEntityCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<MessageEntity> messages,
      int count,
      int totalUnread,
      bool hasMoreOlder,
      bool hasMoreNewer,
      DateTime? firstMsgTime,
      DateTime? lastMsgTime,
      String? olderCursor,
      String? newerCursor});
}

/// @nodoc
class __$PaginationMessagesEntityCopyWithImpl<$Res>
    implements _$PaginationMessagesEntityCopyWith<$Res> {
  __$PaginationMessagesEntityCopyWithImpl(this._self, this._then);

  final _PaginationMessagesEntity _self;
  final $Res Function(_PaginationMessagesEntity) _then;

  /// Create a copy of PaginationMessagesEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? messages = null,
    Object? count = null,
    Object? totalUnread = null,
    Object? hasMoreOlder = null,
    Object? hasMoreNewer = null,
    Object? firstMsgTime = freezed,
    Object? lastMsgTime = freezed,
    Object? olderCursor = freezed,
    Object? newerCursor = freezed,
  }) {
    return _then(_PaginationMessagesEntity(
      messages: null == messages
          ? _self._messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<MessageEntity>,
      count: null == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      totalUnread: null == totalUnread
          ? _self.totalUnread
          : totalUnread // ignore: cast_nullable_to_non_nullable
              as int,
      hasMoreOlder: null == hasMoreOlder
          ? _self.hasMoreOlder
          : hasMoreOlder // ignore: cast_nullable_to_non_nullable
              as bool,
      hasMoreNewer: null == hasMoreNewer
          ? _self.hasMoreNewer
          : hasMoreNewer // ignore: cast_nullable_to_non_nullable
              as bool,
      firstMsgTime: freezed == firstMsgTime
          ? _self.firstMsgTime
          : firstMsgTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastMsgTime: freezed == lastMsgTime
          ? _self.lastMsgTime
          : lastMsgTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      olderCursor: freezed == olderCursor
          ? _self.olderCursor
          : olderCursor // ignore: cast_nullable_to_non_nullable
              as String?,
      newerCursor: freezed == newerCursor
          ? _self.newerCursor
          : newerCursor // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
