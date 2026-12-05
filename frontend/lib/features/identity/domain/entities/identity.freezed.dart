// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'identity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MasterKey {
  Uint8List get publicKey;
  Uint8List get privateKey;

  /// Create a copy of MasterKey
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MasterKeyCopyWith<MasterKey> get copyWith =>
      _$MasterKeyCopyWithImpl<MasterKey>(this as MasterKey, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as MasterKey;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MasterKey &&
            const DeepCollectionEquality()
                .equals(other.publicKey, _this.publicKey) &&
            const DeepCollectionEquality()
                .equals(other.privateKey, _this.privateKey));
  }

  @override
  int get hashCode {
    final _this = this as MasterKey;
    return Object.hash(
        runtimeType,
        const DeepCollectionEquality().hash(_this.publicKey),
        const DeepCollectionEquality().hash(_this.privateKey));
  }

  @override
  String toString() {
    final _this = this as MasterKey;
    return 'MasterKey(publicKey: ${_this.publicKey}, privateKey: ${_this.privateKey})';
  }
}

/// @nodoc
abstract mixin class $MasterKeyCopyWith<$Res> {
  factory $MasterKeyCopyWith(MasterKey value, $Res Function(MasterKey) _then) =
      _$MasterKeyCopyWithImpl;
  @useResult
  $Res call({Uint8List publicKey, Uint8List privateKey});
}

/// @nodoc
class _$MasterKeyCopyWithImpl<$Res> implements $MasterKeyCopyWith<$Res> {
  _$MasterKeyCopyWithImpl(this._self, this._then);

  final MasterKey _self;
  final $Res Function(MasterKey) _then;

  /// Create a copy of MasterKey
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? publicKey = null,
    Object? privateKey = null,
  }) {
    return _then(MasterKey(
      publicKey: null == publicKey
          ? _self.publicKey
          : publicKey // ignore: cast_nullable_to_non_nullable
              as Uint8List,
      privateKey: null == privateKey
          ? _self.privateKey
          : privateKey // ignore: cast_nullable_to_non_nullable
              as Uint8List,
    ));
  }
}

/// Adds pattern-matching-related methods to [MasterKey].
extension MasterKeyPatterns on MasterKey {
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
    TResult Function(_MasterKey value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MasterKey() when $default != null:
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
    TResult Function(_MasterKey value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MasterKey():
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
    TResult? Function(_MasterKey value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MasterKey() when $default != null:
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
    TResult Function(Uint8List publicKey, Uint8List privateKey)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MasterKey() when $default != null:
        return $default(_that.publicKey, _that.privateKey);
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
    TResult Function(Uint8List publicKey, Uint8List privateKey) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MasterKey():
        return $default(_that.publicKey, _that.privateKey);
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
    TResult? Function(Uint8List publicKey, Uint8List privateKey)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MasterKey() when $default != null:
        return $default(_that.publicKey, _that.privateKey);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _MasterKey implements MasterKey {
  const _MasterKey({required this.publicKey, required this.privateKey});

  @override
  final Uint8List publicKey;
  @override
  final Uint8List privateKey;

  /// Create a copy of MasterKey
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MasterKeyCopyWith<_MasterKey> get copyWith =>
      __$MasterKeyCopyWithImpl<_MasterKey>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MasterKey &&
            const DeepCollectionEquality().equals(other.publicKey, publicKey) &&
            const DeepCollectionEquality()
                .equals(other.privateKey, privateKey));
  }

  @override
  int get hashCode {
    return Object.hash(
        runtimeType,
        const DeepCollectionEquality().hash(publicKey),
        const DeepCollectionEquality().hash(privateKey));
  }

  @override
  String toString() {
    return 'MasterKey(publicKey: $publicKey, privateKey: $privateKey)';
  }
}

/// @nodoc
abstract mixin class _$MasterKeyCopyWith<$Res>
    implements $MasterKeyCopyWith<$Res> {
  factory _$MasterKeyCopyWith(
          _MasterKey value, $Res Function(_MasterKey) _then) =
      __$MasterKeyCopyWithImpl;
  @override
  @useResult
  $Res call({Uint8List publicKey, Uint8List privateKey});
}

/// @nodoc
class __$MasterKeyCopyWithImpl<$Res> implements _$MasterKeyCopyWith<$Res> {
  __$MasterKeyCopyWithImpl(this._self, this._then);

  final _MasterKey _self;
  final $Res Function(_MasterKey) _then;

  /// Create a copy of MasterKey
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? publicKey = null,
    Object? privateKey = null,
  }) {
    return _then(_MasterKey(
      publicKey: null == publicKey
          ? _self.publicKey
          : publicKey // ignore: cast_nullable_to_non_nullable
              as Uint8List,
      privateKey: null == privateKey
          ? _self.privateKey
          : privateKey // ignore: cast_nullable_to_non_nullable
              as Uint8List,
    ));
  }
}

/// @nodoc
mixin _$DeviceKey {
  Uint8List get publicKey;
  Uint8List get privateKey;

  /// Create a copy of DeviceKey
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeviceKeyCopyWith<DeviceKey> get copyWith =>
      _$DeviceKeyCopyWithImpl<DeviceKey>(this as DeviceKey, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as DeviceKey;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeviceKey &&
            const DeepCollectionEquality()
                .equals(other.publicKey, _this.publicKey) &&
            const DeepCollectionEquality()
                .equals(other.privateKey, _this.privateKey));
  }

  @override
  int get hashCode {
    final _this = this as DeviceKey;
    return Object.hash(
        runtimeType,
        const DeepCollectionEquality().hash(_this.publicKey),
        const DeepCollectionEquality().hash(_this.privateKey));
  }

  @override
  String toString() {
    final _this = this as DeviceKey;
    return 'DeviceKey(publicKey: ${_this.publicKey}, privateKey: ${_this.privateKey})';
  }
}

/// @nodoc
abstract mixin class $DeviceKeyCopyWith<$Res> {
  factory $DeviceKeyCopyWith(DeviceKey value, $Res Function(DeviceKey) _then) =
      _$DeviceKeyCopyWithImpl;
  @useResult
  $Res call({Uint8List publicKey, Uint8List privateKey});
}

/// @nodoc
class _$DeviceKeyCopyWithImpl<$Res> implements $DeviceKeyCopyWith<$Res> {
  _$DeviceKeyCopyWithImpl(this._self, this._then);

  final DeviceKey _self;
  final $Res Function(DeviceKey) _then;

  /// Create a copy of DeviceKey
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? publicKey = null,
    Object? privateKey = null,
  }) {
    return _then(DeviceKey(
      publicKey: null == publicKey
          ? _self.publicKey
          : publicKey // ignore: cast_nullable_to_non_nullable
              as Uint8List,
      privateKey: null == privateKey
          ? _self.privateKey
          : privateKey // ignore: cast_nullable_to_non_nullable
              as Uint8List,
    ));
  }
}

/// Adds pattern-matching-related methods to [DeviceKey].
extension DeviceKeyPatterns on DeviceKey {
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
    TResult Function(_DeviceKey value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DeviceKey() when $default != null:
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
    TResult Function(_DeviceKey value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DeviceKey():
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
    TResult? Function(_DeviceKey value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DeviceKey() when $default != null:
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
    TResult Function(Uint8List publicKey, Uint8List privateKey)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DeviceKey() when $default != null:
        return $default(_that.publicKey, _that.privateKey);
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
    TResult Function(Uint8List publicKey, Uint8List privateKey) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DeviceKey():
        return $default(_that.publicKey, _that.privateKey);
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
    TResult? Function(Uint8List publicKey, Uint8List privateKey)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DeviceKey() when $default != null:
        return $default(_that.publicKey, _that.privateKey);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _DeviceKey extends DeviceKey {
  const _DeviceKey({required this.publicKey, required this.privateKey})
      : super._();

  @override
  final Uint8List publicKey;
  @override
  final Uint8List privateKey;

  /// Create a copy of DeviceKey
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeviceKeyCopyWith<_DeviceKey> get copyWith =>
      __$DeviceKeyCopyWithImpl<_DeviceKey>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DeviceKey &&
            const DeepCollectionEquality().equals(other.publicKey, publicKey) &&
            const DeepCollectionEquality()
                .equals(other.privateKey, privateKey));
  }

  @override
  int get hashCode {
    return Object.hash(
        runtimeType,
        const DeepCollectionEquality().hash(publicKey),
        const DeepCollectionEquality().hash(privateKey));
  }

  @override
  String toString() {
    return 'DeviceKey(publicKey: $publicKey, privateKey: $privateKey)';
  }
}

/// @nodoc
abstract mixin class _$DeviceKeyCopyWith<$Res>
    implements $DeviceKeyCopyWith<$Res> {
  factory _$DeviceKeyCopyWith(
          _DeviceKey value, $Res Function(_DeviceKey) _then) =
      __$DeviceKeyCopyWithImpl;
  @override
  @useResult
  $Res call({Uint8List publicKey, Uint8List privateKey});
}

/// @nodoc
class __$DeviceKeyCopyWithImpl<$Res> implements _$DeviceKeyCopyWith<$Res> {
  __$DeviceKeyCopyWithImpl(this._self, this._then);

  final _DeviceKey _self;
  final $Res Function(_DeviceKey) _then;

  /// Create a copy of DeviceKey
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? publicKey = null,
    Object? privateKey = null,
  }) {
    return _then(_DeviceKey(
      publicKey: null == publicKey
          ? _self.publicKey
          : publicKey // ignore: cast_nullable_to_non_nullable
              as Uint8List,
      privateKey: null == privateKey
          ? _self.privateKey
          : privateKey // ignore: cast_nullable_to_non_nullable
              as Uint8List,
    ));
  }
}

/// @nodoc
mixin _$Identity {
  String get userId;
  MasterKey get masterKey;
  DeviceKey get deviceKey;

  /// Create a copy of Identity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $IdentityCopyWith<Identity> get copyWith =>
      _$IdentityCopyWithImpl<Identity>(this as Identity, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Identity;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Identity &&
            (identical(other.userId, _this.userId) ||
                other.userId == _this.userId) &&
            (identical(other.masterKey, _this.masterKey) ||
                other.masterKey == _this.masterKey) &&
            (identical(other.deviceKey, _this.deviceKey) ||
                other.deviceKey == _this.deviceKey));
  }

  @override
  int get hashCode {
    final _this = this as Identity;
    return Object.hash(
        runtimeType, _this.userId, _this.masterKey, _this.deviceKey);
  }

  @override
  String toString() {
    final _this = this as Identity;
    return 'Identity(userId: ${_this.userId}, masterKey: ${_this.masterKey}, deviceKey: ${_this.deviceKey})';
  }
}

/// @nodoc
abstract mixin class $IdentityCopyWith<$Res> {
  factory $IdentityCopyWith(Identity value, $Res Function(Identity) _then) =
      _$IdentityCopyWithImpl;
  @useResult
  $Res call({String userId, MasterKey masterKey, DeviceKey deviceKey});

  $MasterKeyCopyWith<$Res> get masterKey;
  $DeviceKeyCopyWith<$Res> get deviceKey;
}

/// @nodoc
class _$IdentityCopyWithImpl<$Res> implements $IdentityCopyWith<$Res> {
  _$IdentityCopyWithImpl(this._self, this._then);

  final Identity _self;
  final $Res Function(Identity) _then;

  /// Create a copy of Identity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? masterKey = null,
    Object? deviceKey = null,
  }) {
    return _then(Identity(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      masterKey: null == masterKey
          ? _self.masterKey
          : masterKey // ignore: cast_nullable_to_non_nullable
              as MasterKey,
      deviceKey: null == deviceKey
          ? _self.deviceKey
          : deviceKey // ignore: cast_nullable_to_non_nullable
              as DeviceKey,
    ));
  }

  /// Create a copy of Identity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MasterKeyCopyWith<$Res> get masterKey {
    return $MasterKeyCopyWith<$Res>(_self.masterKey, (value) {
      return _then(_self.copyWith(masterKey: value));
    });
  }

  /// Create a copy of Identity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeviceKeyCopyWith<$Res> get deviceKey {
    return $DeviceKeyCopyWith<$Res>(_self.deviceKey, (value) {
      return _then(_self.copyWith(deviceKey: value));
    });
  }
}

/// Adds pattern-matching-related methods to [Identity].
extension IdentityPatterns on Identity {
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
    TResult Function(_Identity value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Identity() when $default != null:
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
    TResult Function(_Identity value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Identity():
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
    TResult? Function(_Identity value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Identity() when $default != null:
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
    TResult Function(String userId, MasterKey masterKey, DeviceKey deviceKey)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Identity() when $default != null:
        return $default(_that.userId, _that.masterKey, _that.deviceKey);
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
    TResult Function(String userId, MasterKey masterKey, DeviceKey deviceKey)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Identity():
        return $default(_that.userId, _that.masterKey, _that.deviceKey);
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
    TResult? Function(String userId, MasterKey masterKey, DeviceKey deviceKey)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Identity() when $default != null:
        return $default(_that.userId, _that.masterKey, _that.deviceKey);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Identity extends Identity {
  const _Identity(
      {required this.userId, required this.masterKey, required this.deviceKey})
      : super._();

  @override
  final String userId;
  @override
  final MasterKey masterKey;
  @override
  final DeviceKey deviceKey;

  /// Create a copy of Identity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$IdentityCopyWith<_Identity> get copyWith =>
      __$IdentityCopyWithImpl<_Identity>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Identity &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.masterKey, masterKey) ||
                other.masterKey == masterKey) &&
            (identical(other.deviceKey, deviceKey) ||
                other.deviceKey == deviceKey));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, userId, masterKey, deviceKey);
  }

  @override
  String toString() {
    return 'Identity(userId: $userId, masterKey: $masterKey, deviceKey: $deviceKey)';
  }
}

/// @nodoc
abstract mixin class _$IdentityCopyWith<$Res>
    implements $IdentityCopyWith<$Res> {
  factory _$IdentityCopyWith(_Identity value, $Res Function(_Identity) _then) =
      __$IdentityCopyWithImpl;
  @override
  @useResult
  $Res call({String userId, MasterKey masterKey, DeviceKey deviceKey});

  @override
  $MasterKeyCopyWith<$Res> get masterKey;
  @override
  $DeviceKeyCopyWith<$Res> get deviceKey;
}

/// @nodoc
class __$IdentityCopyWithImpl<$Res> implements _$IdentityCopyWith<$Res> {
  __$IdentityCopyWithImpl(this._self, this._then);

  final _Identity _self;
  final $Res Function(_Identity) _then;

  /// Create a copy of Identity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = null,
    Object? masterKey = null,
    Object? deviceKey = null,
  }) {
    return _then(_Identity(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      masterKey: null == masterKey
          ? _self.masterKey
          : masterKey // ignore: cast_nullable_to_non_nullable
              as MasterKey,
      deviceKey: null == deviceKey
          ? _self.deviceKey
          : deviceKey // ignore: cast_nullable_to_non_nullable
              as DeviceKey,
    ));
  }

  /// Create a copy of Identity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MasterKeyCopyWith<$Res> get masterKey {
    return $MasterKeyCopyWith<$Res>(_self.masterKey, (value) {
      return _then(_self.copyWith(masterKey: value));
    });
  }

  /// Create a copy of Identity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeviceKeyCopyWith<$Res> get deviceKey {
    return $DeviceKeyCopyWith<$Res>(_self.deviceKey, (value) {
      return _then(_self.copyWith(deviceKey: value));
    });
  }
}

// dart format on
