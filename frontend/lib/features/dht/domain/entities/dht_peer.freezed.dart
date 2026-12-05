// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dht_peer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DhtPeer {
  String get peerId;
  String? get userId;
  String? get displayName;
  String? get publicKey;
  String? get address;
  DateTime? get lastSeen;

  /// Create a copy of DhtPeer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DhtPeerCopyWith<DhtPeer> get copyWith =>
      _$DhtPeerCopyWithImpl<DhtPeer>(this as DhtPeer, _$identity);

  /// Serializes this DhtPeer to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as DhtPeer;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DhtPeer &&
            (identical(other.peerId, _this.peerId) ||
                other.peerId == _this.peerId) &&
            (identical(other.userId, _this.userId) ||
                other.userId == _this.userId) &&
            (identical(other.displayName, _this.displayName) ||
                other.displayName == _this.displayName) &&
            (identical(other.publicKey, _this.publicKey) ||
                other.publicKey == _this.publicKey) &&
            (identical(other.address, _this.address) ||
                other.address == _this.address) &&
            (identical(other.lastSeen, _this.lastSeen) ||
                other.lastSeen == _this.lastSeen));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as DhtPeer;
    return Object.hash(runtimeType, _this.peerId, _this.userId,
        _this.displayName, _this.publicKey, _this.address, _this.lastSeen);
  }

  @override
  String toString() {
    final _this = this as DhtPeer;
    return 'DhtPeer(peerId: ${_this.peerId}, userId: ${_this.userId}, displayName: ${_this.displayName}, publicKey: ${_this.publicKey}, address: ${_this.address}, lastSeen: ${_this.lastSeen})';
  }
}

/// @nodoc
abstract mixin class $DhtPeerCopyWith<$Res> {
  factory $DhtPeerCopyWith(DhtPeer value, $Res Function(DhtPeer) _then) =
      _$DhtPeerCopyWithImpl;
  @useResult
  $Res call(
      {String peerId,
      String? userId,
      String? displayName,
      String? publicKey,
      String? address,
      DateTime? lastSeen});
}

/// @nodoc
class _$DhtPeerCopyWithImpl<$Res> implements $DhtPeerCopyWith<$Res> {
  _$DhtPeerCopyWithImpl(this._self, this._then);

  final DhtPeer _self;
  final $Res Function(DhtPeer) _then;

  /// Create a copy of DhtPeer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? peerId = null,
    Object? userId = freezed,
    Object? displayName = freezed,
    Object? publicKey = freezed,
    Object? address = freezed,
    Object? lastSeen = freezed,
  }) {
    return _then(DhtPeer(
      peerId: null == peerId
          ? _self.peerId
          : peerId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: freezed == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: freezed == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      publicKey: freezed == publicKey
          ? _self.publicKey
          : publicKey // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      lastSeen: freezed == lastSeen
          ? _self.lastSeen
          : lastSeen // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [DhtPeer].
extension DhtPeerPatterns on DhtPeer {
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
    TResult Function(_DhtPeer value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DhtPeer() when $default != null:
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
    TResult Function(_DhtPeer value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DhtPeer():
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
    TResult? Function(_DhtPeer value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DhtPeer() when $default != null:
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
    TResult Function(String peerId, String? userId, String? displayName,
            String? publicKey, String? address, DateTime? lastSeen)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DhtPeer() when $default != null:
        return $default(_that.peerId, _that.userId, _that.displayName,
            _that.publicKey, _that.address, _that.lastSeen);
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
    TResult Function(String peerId, String? userId, String? displayName,
            String? publicKey, String? address, DateTime? lastSeen)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DhtPeer():
        return $default(_that.peerId, _that.userId, _that.displayName,
            _that.publicKey, _that.address, _that.lastSeen);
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
    TResult? Function(String peerId, String? userId, String? displayName,
            String? publicKey, String? address, DateTime? lastSeen)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DhtPeer() when $default != null:
        return $default(_that.peerId, _that.userId, _that.displayName,
            _that.publicKey, _that.address, _that.lastSeen);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _DhtPeer implements DhtPeer {
  const _DhtPeer(
      {required this.peerId,
      this.userId,
      this.displayName,
      this.publicKey,
      this.address,
      this.lastSeen});
  factory _DhtPeer.fromJson(Map<String, dynamic> json) =>
      _$DhtPeerFromJson(json);

  @override
  final String peerId;
  @override
  final String? userId;
  @override
  final String? displayName;
  @override
  final String? publicKey;
  @override
  final String? address;
  @override
  final DateTime? lastSeen;

  /// Create a copy of DhtPeer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DhtPeerCopyWith<_DhtPeer> get copyWith =>
      __$DhtPeerCopyWithImpl<_DhtPeer>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DhtPeerToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DhtPeer &&
            (identical(other.peerId, peerId) || other.peerId == peerId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.publicKey, publicKey) ||
                other.publicKey == publicKey) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.lastSeen, lastSeen) ||
                other.lastSeen == lastSeen));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType, peerId, userId, displayName, publicKey, address, lastSeen);
  }

  @override
  String toString() {
    return 'DhtPeer(peerId: $peerId, userId: $userId, displayName: $displayName, publicKey: $publicKey, address: $address, lastSeen: $lastSeen)';
  }
}

/// @nodoc
abstract mixin class _$DhtPeerCopyWith<$Res> implements $DhtPeerCopyWith<$Res> {
  factory _$DhtPeerCopyWith(_DhtPeer value, $Res Function(_DhtPeer) _then) =
      __$DhtPeerCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String peerId,
      String? userId,
      String? displayName,
      String? publicKey,
      String? address,
      DateTime? lastSeen});
}

/// @nodoc
class __$DhtPeerCopyWithImpl<$Res> implements _$DhtPeerCopyWith<$Res> {
  __$DhtPeerCopyWithImpl(this._self, this._then);

  final _DhtPeer _self;
  final $Res Function(_DhtPeer) _then;

  /// Create a copy of DhtPeer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? peerId = null,
    Object? userId = freezed,
    Object? displayName = freezed,
    Object? publicKey = freezed,
    Object? address = freezed,
    Object? lastSeen = freezed,
  }) {
    return _then(_DhtPeer(
      peerId: null == peerId
          ? _self.peerId
          : peerId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: freezed == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: freezed == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      publicKey: freezed == publicKey
          ? _self.publicKey
          : publicKey // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      lastSeen: freezed == lastSeen
          ? _self.lastSeen
          : lastSeen // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
