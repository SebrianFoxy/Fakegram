// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dht_device.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DhtDevice {
  String get peerId;
  String get publicKey;
  String? get address;
  DateTime get lastSeen;
  bool get isActive;

  /// Create a copy of DhtDevice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DhtDeviceCopyWith<DhtDevice> get copyWith =>
      _$DhtDeviceCopyWithImpl<DhtDevice>(this as DhtDevice, _$identity);

  /// Serializes this DhtDevice to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as DhtDevice;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DhtDevice &&
            (identical(other.peerId, _this.peerId) ||
                other.peerId == _this.peerId) &&
            (identical(other.publicKey, _this.publicKey) ||
                other.publicKey == _this.publicKey) &&
            (identical(other.address, _this.address) ||
                other.address == _this.address) &&
            (identical(other.lastSeen, _this.lastSeen) ||
                other.lastSeen == _this.lastSeen) &&
            (identical(other.isActive, _this.isActive) ||
                other.isActive == _this.isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as DhtDevice;
    return Object.hash(runtimeType, _this.peerId, _this.publicKey,
        _this.address, _this.lastSeen, _this.isActive);
  }

  @override
  String toString() {
    final _this = this as DhtDevice;
    return 'DhtDevice(peerId: ${_this.peerId}, publicKey: ${_this.publicKey}, address: ${_this.address}, lastSeen: ${_this.lastSeen}, isActive: ${_this.isActive})';
  }
}

/// @nodoc
abstract mixin class $DhtDeviceCopyWith<$Res> {
  factory $DhtDeviceCopyWith(DhtDevice value, $Res Function(DhtDevice) _then) =
      _$DhtDeviceCopyWithImpl;
  @useResult
  $Res call(
      {String peerId,
      String publicKey,
      String? address,
      DateTime lastSeen,
      bool isActive});
}

/// @nodoc
class _$DhtDeviceCopyWithImpl<$Res> implements $DhtDeviceCopyWith<$Res> {
  _$DhtDeviceCopyWithImpl(this._self, this._then);

  final DhtDevice _self;
  final $Res Function(DhtDevice) _then;

  /// Create a copy of DhtDevice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? peerId = null,
    Object? publicKey = null,
    Object? address = freezed,
    Object? lastSeen = null,
    Object? isActive = null,
  }) {
    return _then(DhtDevice(
      peerId: null == peerId
          ? _self.peerId
          : peerId // ignore: cast_nullable_to_non_nullable
              as String,
      publicKey: null == publicKey
          ? _self.publicKey
          : publicKey // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      lastSeen: null == lastSeen
          ? _self.lastSeen
          : lastSeen // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [DhtDevice].
extension DhtDevicePatterns on DhtDevice {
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
    TResult Function(_DhtDevice value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DhtDevice() when $default != null:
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
    TResult Function(_DhtDevice value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DhtDevice():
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
    TResult? Function(_DhtDevice value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DhtDevice() when $default != null:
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
    TResult Function(String peerId, String publicKey, String? address,
            DateTime lastSeen, bool isActive)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DhtDevice() when $default != null:
        return $default(_that.peerId, _that.publicKey, _that.address,
            _that.lastSeen, _that.isActive);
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
    TResult Function(String peerId, String publicKey, String? address,
            DateTime lastSeen, bool isActive)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DhtDevice():
        return $default(_that.peerId, _that.publicKey, _that.address,
            _that.lastSeen, _that.isActive);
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
    TResult? Function(String peerId, String publicKey, String? address,
            DateTime lastSeen, bool isActive)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DhtDevice() when $default != null:
        return $default(_that.peerId, _that.publicKey, _that.address,
            _that.lastSeen, _that.isActive);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _DhtDevice implements DhtDevice {
  const _DhtDevice(
      {required this.peerId,
      required this.publicKey,
      this.address,
      required this.lastSeen,
      this.isActive = true});
  factory _DhtDevice.fromJson(Map<String, dynamic> json) =>
      _$DhtDeviceFromJson(json);

  @override
  final String peerId;
  @override
  final String publicKey;
  @override
  final String? address;
  @override
  final DateTime lastSeen;
  @override
  @JsonKey()
  final bool isActive;

  /// Create a copy of DhtDevice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DhtDeviceCopyWith<_DhtDevice> get copyWith =>
      __$DhtDeviceCopyWithImpl<_DhtDevice>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DhtDeviceToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DhtDevice &&
            (identical(other.peerId, peerId) || other.peerId == peerId) &&
            (identical(other.publicKey, publicKey) ||
                other.publicKey == publicKey) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.lastSeen, lastSeen) ||
                other.lastSeen == lastSeen) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType, peerId, publicKey, address, lastSeen, isActive);
  }

  @override
  String toString() {
    return 'DhtDevice(peerId: $peerId, publicKey: $publicKey, address: $address, lastSeen: $lastSeen, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class _$DhtDeviceCopyWith<$Res>
    implements $DhtDeviceCopyWith<$Res> {
  factory _$DhtDeviceCopyWith(
          _DhtDevice value, $Res Function(_DhtDevice) _then) =
      __$DhtDeviceCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String peerId,
      String publicKey,
      String? address,
      DateTime lastSeen,
      bool isActive});
}

/// @nodoc
class __$DhtDeviceCopyWithImpl<$Res> implements _$DhtDeviceCopyWith<$Res> {
  __$DhtDeviceCopyWithImpl(this._self, this._then);

  final _DhtDevice _self;
  final $Res Function(_DhtDevice) _then;

  /// Create a copy of DhtDevice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? peerId = null,
    Object? publicKey = null,
    Object? address = freezed,
    Object? lastSeen = null,
    Object? isActive = null,
  }) {
    return _then(_DhtDevice(
      peerId: null == peerId
          ? _self.peerId
          : peerId // ignore: cast_nullable_to_non_nullable
              as String,
      publicKey: null == publicKey
          ? _self.publicKey
          : publicKey // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      lastSeen: null == lastSeen
          ? _self.lastSeen
          : lastSeen // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
