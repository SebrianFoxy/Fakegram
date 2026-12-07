// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dht_user_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DhtUserProfile {
  String get userId;
  String? get displayName;
  String get masterPublicKey;
  List<DhtDevice> get devices;
  String get signature;
  DateTime get updatedAt;
  int get sequence;

  /// Create a copy of DhtUserProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DhtUserProfileCopyWith<DhtUserProfile> get copyWith =>
      _$DhtUserProfileCopyWithImpl<DhtUserProfile>(
          this as DhtUserProfile, _$identity);

  /// Serializes this DhtUserProfile to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as DhtUserProfile;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DhtUserProfile &&
            (identical(other.userId, _this.userId) ||
                other.userId == _this.userId) &&
            (identical(other.displayName, _this.displayName) ||
                other.displayName == _this.displayName) &&
            (identical(other.masterPublicKey, _this.masterPublicKey) ||
                other.masterPublicKey == _this.masterPublicKey) &&
            const DeepCollectionEquality()
                .equals(other.devices, _this.devices) &&
            (identical(other.signature, _this.signature) ||
                other.signature == _this.signature) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt) &&
            (identical(other.sequence, _this.sequence) ||
                other.sequence == _this.sequence));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as DhtUserProfile;
    return Object.hash(
        runtimeType,
        _this.userId,
        _this.displayName,
        _this.masterPublicKey,
        const DeepCollectionEquality().hash(_this.devices),
        _this.signature,
        _this.updatedAt,
        _this.sequence);
  }

  @override
  String toString() {
    final _this = this as DhtUserProfile;
    return 'DhtUserProfile(userId: ${_this.userId}, displayName: ${_this.displayName}, masterPublicKey: ${_this.masterPublicKey}, devices: ${_this.devices}, signature: ${_this.signature}, updatedAt: ${_this.updatedAt}, sequence: ${_this.sequence})';
  }
}

/// @nodoc
abstract mixin class $DhtUserProfileCopyWith<$Res> {
  factory $DhtUserProfileCopyWith(
          DhtUserProfile value, $Res Function(DhtUserProfile) _then) =
      _$DhtUserProfileCopyWithImpl;
  @useResult
  $Res call(
      {String userId,
      String? displayName,
      String masterPublicKey,
      List<DhtDevice> devices,
      String signature,
      DateTime updatedAt,
      int sequence});
}

/// @nodoc
class _$DhtUserProfileCopyWithImpl<$Res>
    implements $DhtUserProfileCopyWith<$Res> {
  _$DhtUserProfileCopyWithImpl(this._self, this._then);

  final DhtUserProfile _self;
  final $Res Function(DhtUserProfile) _then;

  /// Create a copy of DhtUserProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? displayName = freezed,
    Object? masterPublicKey = null,
    Object? devices = null,
    Object? signature = null,
    Object? updatedAt = null,
    Object? sequence = null,
  }) {
    return _then(DhtUserProfile(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: freezed == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      masterPublicKey: null == masterPublicKey
          ? _self.masterPublicKey
          : masterPublicKey // ignore: cast_nullable_to_non_nullable
              as String,
      devices: null == devices
          ? _self.devices
          : devices // ignore: cast_nullable_to_non_nullable
              as List<DhtDevice>,
      signature: null == signature
          ? _self.signature
          : signature // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sequence: null == sequence
          ? _self.sequence
          : sequence // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [DhtUserProfile].
extension DhtUserProfilePatterns on DhtUserProfile {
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
    TResult Function(_DhtUserProfile value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DhtUserProfile() when $default != null:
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
    TResult Function(_DhtUserProfile value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DhtUserProfile():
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
    TResult? Function(_DhtUserProfile value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DhtUserProfile() when $default != null:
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
            String userId,
            String? displayName,
            String masterPublicKey,
            List<DhtDevice> devices,
            String signature,
            DateTime updatedAt,
            int sequence)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DhtUserProfile() when $default != null:
        return $default(_that.userId, _that.displayName, _that.masterPublicKey,
            _that.devices, _that.signature, _that.updatedAt, _that.sequence);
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
            String userId,
            String? displayName,
            String masterPublicKey,
            List<DhtDevice> devices,
            String signature,
            DateTime updatedAt,
            int sequence)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DhtUserProfile():
        return $default(_that.userId, _that.displayName, _that.masterPublicKey,
            _that.devices, _that.signature, _that.updatedAt, _that.sequence);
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
            String userId,
            String? displayName,
            String masterPublicKey,
            List<DhtDevice> devices,
            String signature,
            DateTime updatedAt,
            int sequence)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DhtUserProfile() when $default != null:
        return $default(_that.userId, _that.displayName, _that.masterPublicKey,
            _that.devices, _that.signature, _that.updatedAt, _that.sequence);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _DhtUserProfile implements DhtUserProfile {
  const _DhtUserProfile(
      {required this.userId,
      this.displayName,
      required this.masterPublicKey,
      required List<DhtDevice> devices,
      required this.signature,
      required this.updatedAt,
      this.sequence = 0})
      : _devices = devices;
  factory _DhtUserProfile.fromJson(Map<String, dynamic> json) =>
      _$DhtUserProfileFromJson(json);

  @override
  final String userId;
  @override
  final String? displayName;
  @override
  final String masterPublicKey;
  final List<DhtDevice> _devices;
  @override
  List<DhtDevice> get devices {
    if (_devices is EqualUnmodifiableListView) return _devices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_devices);
  }

  @override
  final String signature;
  @override
  final DateTime updatedAt;
  @override
  @JsonKey()
  final int sequence;

  /// Create a copy of DhtUserProfile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DhtUserProfileCopyWith<_DhtUserProfile> get copyWith =>
      __$DhtUserProfileCopyWithImpl<_DhtUserProfile>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DhtUserProfileToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DhtUserProfile &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.masterPublicKey, masterPublicKey) ||
                other.masterPublicKey == masterPublicKey) &&
            const DeepCollectionEquality().equals(other.devices, _devices) &&
            (identical(other.signature, signature) ||
                other.signature == signature) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.sequence, sequence) ||
                other.sequence == sequence));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType,
        userId,
        displayName,
        masterPublicKey,
        const DeepCollectionEquality().hash(_devices),
        signature,
        updatedAt,
        sequence);
  }

  @override
  String toString() {
    return 'DhtUserProfile(userId: $userId, displayName: $displayName, masterPublicKey: $masterPublicKey, devices: $devices, signature: $signature, updatedAt: $updatedAt, sequence: $sequence)';
  }
}

/// @nodoc
abstract mixin class _$DhtUserProfileCopyWith<$Res>
    implements $DhtUserProfileCopyWith<$Res> {
  factory _$DhtUserProfileCopyWith(
          _DhtUserProfile value, $Res Function(_DhtUserProfile) _then) =
      __$DhtUserProfileCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String userId,
      String? displayName,
      String masterPublicKey,
      List<DhtDevice> devices,
      String signature,
      DateTime updatedAt,
      int sequence});
}

/// @nodoc
class __$DhtUserProfileCopyWithImpl<$Res>
    implements _$DhtUserProfileCopyWith<$Res> {
  __$DhtUserProfileCopyWithImpl(this._self, this._then);

  final _DhtUserProfile _self;
  final $Res Function(_DhtUserProfile) _then;

  /// Create a copy of DhtUserProfile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = null,
    Object? displayName = freezed,
    Object? masterPublicKey = null,
    Object? devices = null,
    Object? signature = null,
    Object? updatedAt = null,
    Object? sequence = null,
  }) {
    return _then(_DhtUserProfile(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: freezed == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      masterPublicKey: null == masterPublicKey
          ? _self.masterPublicKey
          : masterPublicKey // ignore: cast_nullable_to_non_nullable
              as String,
      devices: null == devices
          ? _self._devices
          : devices // ignore: cast_nullable_to_non_nullable
              as List<DhtDevice>,
      signature: null == signature
          ? _self.signature
          : signature // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sequence: null == sequence
          ? _self.sequence
          : sequence // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
