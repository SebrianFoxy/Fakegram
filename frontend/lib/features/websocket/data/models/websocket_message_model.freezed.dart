// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'websocket_message_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WebSocketMessageModel {
  String get type;
  Map<String, dynamic> get payload;

  /// Create a copy of WebSocketMessageModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WebSocketMessageModelCopyWith<WebSocketMessageModel> get copyWith =>
      _$WebSocketMessageModelCopyWithImpl<WebSocketMessageModel>(
          this as WebSocketMessageModel, _$identity);

  /// Serializes this WebSocketMessageModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as WebSocketMessageModel;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WebSocketMessageModel &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            const DeepCollectionEquality()
                .equals(other.payload, _this.payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as WebSocketMessageModel;
    return Object.hash(runtimeType, _this.type,
        const DeepCollectionEquality().hash(_this.payload));
  }

  @override
  String toString() {
    final _this = this as WebSocketMessageModel;
    return 'WebSocketMessageModel(type: ${_this.type}, payload: ${_this.payload})';
  }
}

/// @nodoc
abstract mixin class $WebSocketMessageModelCopyWith<$Res> {
  factory $WebSocketMessageModelCopyWith(WebSocketMessageModel value,
          $Res Function(WebSocketMessageModel) _then) =
      _$WebSocketMessageModelCopyWithImpl;
  @useResult
  $Res call({String type, Map<String, dynamic> payload});
}

/// @nodoc
class _$WebSocketMessageModelCopyWithImpl<$Res>
    implements $WebSocketMessageModelCopyWith<$Res> {
  _$WebSocketMessageModelCopyWithImpl(this._self, this._then);

  final WebSocketMessageModel _self;
  final $Res Function(WebSocketMessageModel) _then;

  /// Create a copy of WebSocketMessageModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? payload = null,
  }) {
    return _then(WebSocketMessageModel(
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

/// Adds pattern-matching-related methods to [WebSocketMessageModel].
extension WebSocketMessageModelPatterns on WebSocketMessageModel {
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
    TResult Function(_WebSocketMessageModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WebSocketMessageModel() when $default != null:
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
    TResult Function(_WebSocketMessageModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WebSocketMessageModel():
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
    TResult? Function(_WebSocketMessageModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WebSocketMessageModel() when $default != null:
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
      case _WebSocketMessageModel() when $default != null:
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
      case _WebSocketMessageModel():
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
      case _WebSocketMessageModel() when $default != null:
        return $default(_that.type, _that.payload);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _WebSocketMessageModel extends WebSocketMessageModel {
  const _WebSocketMessageModel(
      {required this.type, required Map<String, dynamic> payload})
      : _payload = payload,
        super._();
  factory _WebSocketMessageModel.fromJson(Map<String, dynamic> json) =>
      _$WebSocketMessageModelFromJson(json);

  @override
  final String type;
  final Map<String, dynamic> _payload;
  @override
  Map<String, dynamic> get payload {
    if (_payload is EqualUnmodifiableMapView) return _payload;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_payload);
  }

  /// Create a copy of WebSocketMessageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WebSocketMessageModelCopyWith<_WebSocketMessageModel> get copyWith =>
      __$WebSocketMessageModelCopyWithImpl<_WebSocketMessageModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$WebSocketMessageModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WebSocketMessageModel &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(other.payload, _payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType, type, const DeepCollectionEquality().hash(_payload));
  }

  @override
  String toString() {
    return 'WebSocketMessageModel(type: $type, payload: $payload)';
  }
}

/// @nodoc
abstract mixin class _$WebSocketMessageModelCopyWith<$Res>
    implements $WebSocketMessageModelCopyWith<$Res> {
  factory _$WebSocketMessageModelCopyWith(_WebSocketMessageModel value,
          $Res Function(_WebSocketMessageModel) _then) =
      __$WebSocketMessageModelCopyWithImpl;
  @override
  @useResult
  $Res call({String type, Map<String, dynamic> payload});
}

/// @nodoc
class __$WebSocketMessageModelCopyWithImpl<$Res>
    implements _$WebSocketMessageModelCopyWith<$Res> {
  __$WebSocketMessageModelCopyWithImpl(this._self, this._then);

  final _WebSocketMessageModel _self;
  final $Res Function(_WebSocketMessageModel) _then;

  /// Create a copy of WebSocketMessageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? type = null,
    Object? payload = null,
  }) {
    return _then(_WebSocketMessageModel(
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
