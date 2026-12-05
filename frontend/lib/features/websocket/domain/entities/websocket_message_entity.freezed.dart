// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'websocket_message_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WebSocketMessageEntity {
  String get type;
  Map<String, dynamic> get payload;

  /// Create a copy of WebSocketMessageEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WebSocketMessageEntityCopyWith<WebSocketMessageEntity> get copyWith =>
      _$WebSocketMessageEntityCopyWithImpl<WebSocketMessageEntity>(
          this as WebSocketMessageEntity, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as WebSocketMessageEntity;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WebSocketMessageEntity &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            const DeepCollectionEquality()
                .equals(other.payload, _this.payload));
  }

  @override
  int get hashCode {
    final _this = this as WebSocketMessageEntity;
    return Object.hash(runtimeType, _this.type,
        const DeepCollectionEquality().hash(_this.payload));
  }

  @override
  String toString() {
    final _this = this as WebSocketMessageEntity;
    return 'WebSocketMessageEntity(type: ${_this.type}, payload: ${_this.payload})';
  }
}

/// @nodoc
abstract mixin class $WebSocketMessageEntityCopyWith<$Res> {
  factory $WebSocketMessageEntityCopyWith(WebSocketMessageEntity value,
          $Res Function(WebSocketMessageEntity) _then) =
      _$WebSocketMessageEntityCopyWithImpl;
  @useResult
  $Res call({String type, Map<String, dynamic> payload});
}

/// @nodoc
class _$WebSocketMessageEntityCopyWithImpl<$Res>
    implements $WebSocketMessageEntityCopyWith<$Res> {
  _$WebSocketMessageEntityCopyWithImpl(this._self, this._then);

  final WebSocketMessageEntity _self;
  final $Res Function(WebSocketMessageEntity) _then;

  /// Create a copy of WebSocketMessageEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? payload = null,
  }) {
    return _then(WebSocketMessageEntity(
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      payload: null == payload
          ? _self.payload
          : payload // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// Adds pattern-matching-related methods to [WebSocketMessageEntity].
extension WebSocketMessageEntityPatterns on WebSocketMessageEntity {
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
    TResult Function(_WebSocketMessageEntity value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WebSocketMessageEntity() when $default != null:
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
    TResult Function(_WebSocketMessageEntity value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WebSocketMessageEntity():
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
    TResult? Function(_WebSocketMessageEntity value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WebSocketMessageEntity() when $default != null:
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
    TResult Function(String type, Map<String, dynamic> payload)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WebSocketMessageEntity() when $default != null:
        return $default(_that.type, _that.payload);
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
    TResult Function(String type, Map<String, dynamic> payload) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WebSocketMessageEntity():
        return $default(_that.type, _that.payload);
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
    TResult? Function(String type, Map<String, dynamic> payload)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WebSocketMessageEntity() when $default != null:
        return $default(_that.type, _that.payload);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _WebSocketMessageEntity extends WebSocketMessageEntity {
  const _WebSocketMessageEntity(
      {required this.type, required Map<String, dynamic> payload})
      : _payload = payload,
        super._();

  @override
  final String type;
  final Map<String, dynamic> _payload;
  @override
  Map<String, dynamic> get payload {
    if (_payload is EqualUnmodifiableMapView) return _payload;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_payload);
  }

  /// Create a copy of WebSocketMessageEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WebSocketMessageEntityCopyWith<_WebSocketMessageEntity> get copyWith =>
      __$WebSocketMessageEntityCopyWithImpl<_WebSocketMessageEntity>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WebSocketMessageEntity &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(other.payload, _payload));
  }

  @override
  int get hashCode {
    return Object.hash(
        runtimeType, type, const DeepCollectionEquality().hash(_payload));
  }

  @override
  String toString() {
    return 'WebSocketMessageEntity(type: $type, payload: $payload)';
  }
}

/// @nodoc
abstract mixin class _$WebSocketMessageEntityCopyWith<$Res>
    implements $WebSocketMessageEntityCopyWith<$Res> {
  factory _$WebSocketMessageEntityCopyWith(_WebSocketMessageEntity value,
          $Res Function(_WebSocketMessageEntity) _then) =
      __$WebSocketMessageEntityCopyWithImpl;
  @override
  @useResult
  $Res call({String type, Map<String, dynamic> payload});
}

/// @nodoc
class __$WebSocketMessageEntityCopyWithImpl<$Res>
    implements _$WebSocketMessageEntityCopyWith<$Res> {
  __$WebSocketMessageEntityCopyWithImpl(this._self, this._then);

  final _WebSocketMessageEntity _self;
  final $Res Function(_WebSocketMessageEntity) _then;

  /// Create a copy of WebSocketMessageEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? type = null,
    Object? payload = null,
  }) {
    return _then(_WebSocketMessageEntity(
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      payload: null == payload
          ? _self._payload
          : payload // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

// dart format on
