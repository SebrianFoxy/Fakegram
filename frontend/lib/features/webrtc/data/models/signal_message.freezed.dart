// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'signal_message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SignalMessage {
  @JsonKey(name: 'sender_id')
  String get senderId;
  @JsonKey(name: 'recipient_id')
  String get recipientId;
  @JsonKey(name: 'sender_peer_id')
  String get senderPeerId;
  @JsonKey(name: 'recipient_peer_id')
  String get recipientPeerId;
  @JsonKey(fromJson: SignalKind.fromString)
  SignalKind get kind;
  Map<String, dynamic> get data;

  /// Create a copy of SignalMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SignalMessageCopyWith<SignalMessage> get copyWith =>
      _$SignalMessageCopyWithImpl<SignalMessage>(
          this as SignalMessage, _$identity);

  /// Serializes this SignalMessage to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as SignalMessage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SignalMessage &&
            (identical(other.senderId, _this.senderId) ||
                other.senderId == _this.senderId) &&
            (identical(other.recipientId, _this.recipientId) ||
                other.recipientId == _this.recipientId) &&
            (identical(other.senderPeerId, _this.senderPeerId) ||
                other.senderPeerId == _this.senderPeerId) &&
            (identical(other.recipientPeerId, _this.recipientPeerId) ||
                other.recipientPeerId == _this.recipientPeerId) &&
            (identical(other.kind, _this.kind) || other.kind == _this.kind) &&
            const DeepCollectionEquality().equals(other.data, _this.data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as SignalMessage;
    return Object.hash(
        runtimeType,
        _this.senderId,
        _this.recipientId,
        _this.senderPeerId,
        _this.recipientPeerId,
        _this.kind,
        const DeepCollectionEquality().hash(_this.data));
  }

  @override
  String toString() {
    final _this = this as SignalMessage;
    return 'SignalMessage(senderId: ${_this.senderId}, recipientId: ${_this.recipientId}, senderPeerId: ${_this.senderPeerId}, recipientPeerId: ${_this.recipientPeerId}, kind: ${_this.kind}, data: ${_this.data})';
  }
}

/// @nodoc
abstract mixin class $SignalMessageCopyWith<$Res> {
  factory $SignalMessageCopyWith(
          SignalMessage value, $Res Function(SignalMessage) _then) =
      _$SignalMessageCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'sender_id') String senderId,
      @JsonKey(name: 'recipient_id') String recipientId,
      @JsonKey(name: 'sender_peer_id') String senderPeerId,
      @JsonKey(name: 'recipient_peer_id') String recipientPeerId,
      @JsonKey(fromJson: SignalKind.fromString) SignalKind kind,
      Map<String, dynamic> data});
}

/// @nodoc
class _$SignalMessageCopyWithImpl<$Res>
    implements $SignalMessageCopyWith<$Res> {
  _$SignalMessageCopyWithImpl(this._self, this._then);

  final SignalMessage _self;
  final $Res Function(SignalMessage) _then;

  /// Create a copy of SignalMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? senderId = null,
    Object? recipientId = null,
    Object? senderPeerId = null,
    Object? recipientPeerId = null,
    Object? kind = null,
    Object? data = null,
  }) {
    return _then(SignalMessage(
      senderId: null == senderId
          ? _self.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as String,
      recipientId: null == recipientId
          ? _self.recipientId
          : recipientId // ignore: cast_nullable_to_non_nullable
              as String,
      senderPeerId: null == senderPeerId
          ? _self.senderPeerId
          : senderPeerId // ignore: cast_nullable_to_non_nullable
              as String,
      recipientPeerId: null == recipientPeerId
          ? _self.recipientPeerId
          : recipientPeerId // ignore: cast_nullable_to_non_nullable
              as String,
      kind: null == kind
          ? _self.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as SignalKind,
      data: null == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// Adds pattern-matching-related methods to [SignalMessage].
extension SignalMessagePatterns on SignalMessage {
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
    TResult Function(_SignalMessage value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SignalMessage() when $default != null:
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
    TResult Function(_SignalMessage value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SignalMessage():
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
    TResult? Function(_SignalMessage value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SignalMessage() when $default != null:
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
            @JsonKey(name: 'sender_id') String senderId,
            @JsonKey(name: 'recipient_id') String recipientId,
            @JsonKey(name: 'sender_peer_id') String senderPeerId,
            @JsonKey(name: 'recipient_peer_id') String recipientPeerId,
            @JsonKey(fromJson: SignalKind.fromString) SignalKind kind,
            Map<String, dynamic> data)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SignalMessage() when $default != null:
        return $default(_that.senderId, _that.recipientId, _that.senderPeerId,
            _that.recipientPeerId, _that.kind, _that.data);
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
            @JsonKey(name: 'sender_id') String senderId,
            @JsonKey(name: 'recipient_id') String recipientId,
            @JsonKey(name: 'sender_peer_id') String senderPeerId,
            @JsonKey(name: 'recipient_peer_id') String recipientPeerId,
            @JsonKey(fromJson: SignalKind.fromString) SignalKind kind,
            Map<String, dynamic> data)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SignalMessage():
        return $default(_that.senderId, _that.recipientId, _that.senderPeerId,
            _that.recipientPeerId, _that.kind, _that.data);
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
            @JsonKey(name: 'sender_id') String senderId,
            @JsonKey(name: 'recipient_id') String recipientId,
            @JsonKey(name: 'sender_peer_id') String senderPeerId,
            @JsonKey(name: 'recipient_peer_id') String recipientPeerId,
            @JsonKey(fromJson: SignalKind.fromString) SignalKind kind,
            Map<String, dynamic> data)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SignalMessage() when $default != null:
        return $default(_that.senderId, _that.recipientId, _that.senderPeerId,
            _that.recipientPeerId, _that.kind, _that.data);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SignalMessage implements SignalMessage {
  const _SignalMessage(
      {@JsonKey(name: 'sender_id') required this.senderId,
      @JsonKey(name: 'recipient_id') required this.recipientId,
      @JsonKey(name: 'sender_peer_id') required this.senderPeerId,
      @JsonKey(name: 'recipient_peer_id') required this.recipientPeerId,
      @JsonKey(fromJson: SignalKind.fromString) required this.kind,
      required Map<String, dynamic> data})
      : _data = data;
  factory _SignalMessage.fromJson(Map<String, dynamic> json) =>
      _$SignalMessageFromJson(json);

  @override
  @JsonKey(name: 'sender_id')
  final String senderId;
  @override
  @JsonKey(name: 'recipient_id')
  final String recipientId;
  @override
  @JsonKey(name: 'sender_peer_id')
  final String senderPeerId;
  @override
  @JsonKey(name: 'recipient_peer_id')
  final String recipientPeerId;
  @override
  @JsonKey(fromJson: SignalKind.fromString)
  final SignalKind kind;
  final Map<String, dynamic> _data;
  @override
  Map<String, dynamic> get data {
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_data);
  }

  /// Create a copy of SignalMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SignalMessageCopyWith<_SignalMessage> get copyWith =>
      __$SignalMessageCopyWithImpl<_SignalMessage>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SignalMessageToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SignalMessage &&
            (identical(other.senderId, senderId) ||
                other.senderId == senderId) &&
            (identical(other.recipientId, recipientId) ||
                other.recipientId == recipientId) &&
            (identical(other.senderPeerId, senderPeerId) ||
                other.senderPeerId == senderPeerId) &&
            (identical(other.recipientPeerId, recipientPeerId) ||
                other.recipientPeerId == recipientPeerId) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            const DeepCollectionEquality().equals(other.data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, senderId, recipientId, senderPeerId,
        recipientPeerId, kind, const DeepCollectionEquality().hash(_data));
  }

  @override
  String toString() {
    return 'SignalMessage(senderId: $senderId, recipientId: $recipientId, senderPeerId: $senderPeerId, recipientPeerId: $recipientPeerId, kind: $kind, data: $data)';
  }
}

/// @nodoc
abstract mixin class _$SignalMessageCopyWith<$Res>
    implements $SignalMessageCopyWith<$Res> {
  factory _$SignalMessageCopyWith(
          _SignalMessage value, $Res Function(_SignalMessage) _then) =
      __$SignalMessageCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'sender_id') String senderId,
      @JsonKey(name: 'recipient_id') String recipientId,
      @JsonKey(name: 'sender_peer_id') String senderPeerId,
      @JsonKey(name: 'recipient_peer_id') String recipientPeerId,
      @JsonKey(fromJson: SignalKind.fromString) SignalKind kind,
      Map<String, dynamic> data});
}

/// @nodoc
class __$SignalMessageCopyWithImpl<$Res>
    implements _$SignalMessageCopyWith<$Res> {
  __$SignalMessageCopyWithImpl(this._self, this._then);

  final _SignalMessage _self;
  final $Res Function(_SignalMessage) _then;

  /// Create a copy of SignalMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? senderId = null,
    Object? recipientId = null,
    Object? senderPeerId = null,
    Object? recipientPeerId = null,
    Object? kind = null,
    Object? data = null,
  }) {
    return _then(_SignalMessage(
      senderId: null == senderId
          ? _self.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as String,
      recipientId: null == recipientId
          ? _self.recipientId
          : recipientId // ignore: cast_nullable_to_non_nullable
              as String,
      senderPeerId: null == senderPeerId
          ? _self.senderPeerId
          : senderPeerId // ignore: cast_nullable_to_non_nullable
              as String,
      recipientPeerId: null == recipientPeerId
          ? _self.recipientPeerId
          : recipientPeerId // ignore: cast_nullable_to_non_nullable
              as String,
      kind: null == kind
          ? _self.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as SignalKind,
      data: null == data
          ? _self._data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

// dart format on
