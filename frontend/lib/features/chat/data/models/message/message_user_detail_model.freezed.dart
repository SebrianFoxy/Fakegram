// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_user_detail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageUserDetailModel {
  @JsonKey(name: 'name')
  String get name;
  @JsonKey(name: 'surname')
  String get surname;
  @JsonKey(name: 'nickname')
  String get nickname;
  @JsonKey(name: 'avatar_url')
  String? get avatarUrl;

  /// Create a copy of MessageUserDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageUserDetailModelCopyWith<MessageUserDetailModel> get copyWith =>
      _$MessageUserDetailModelCopyWithImpl<MessageUserDetailModel>(
          this as MessageUserDetailModel, _$identity);

  /// Serializes this MessageUserDetailModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as MessageUserDetailModel;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageUserDetailModel &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.surname, _this.surname) ||
                other.surname == _this.surname) &&
            (identical(other.nickname, _this.nickname) ||
                other.nickname == _this.nickname) &&
            (identical(other.avatarUrl, _this.avatarUrl) ||
                other.avatarUrl == _this.avatarUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as MessageUserDetailModel;
    return Object.hash(runtimeType, _this.name, _this.surname, _this.nickname,
        _this.avatarUrl);
  }

  @override
  String toString() {
    final _this = this as MessageUserDetailModel;
    return 'MessageUserDetailModel(name: ${_this.name}, surname: ${_this.surname}, nickname: ${_this.nickname}, avatarUrl: ${_this.avatarUrl})';
  }
}

/// @nodoc
abstract mixin class $MessageUserDetailModelCopyWith<$Res> {
  factory $MessageUserDetailModelCopyWith(MessageUserDetailModel value,
          $Res Function(MessageUserDetailModel) _then) =
      _$MessageUserDetailModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'name') String name,
      @JsonKey(name: 'surname') String surname,
      @JsonKey(name: 'nickname') String nickname,
      @JsonKey(name: 'avatar_url') String? avatarUrl});
}

/// @nodoc
class _$MessageUserDetailModelCopyWithImpl<$Res>
    implements $MessageUserDetailModelCopyWith<$Res> {
  _$MessageUserDetailModelCopyWithImpl(this._self, this._then);

  final MessageUserDetailModel _self;
  final $Res Function(MessageUserDetailModel) _then;

  /// Create a copy of MessageUserDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? surname = null,
    Object? nickname = null,
    Object? avatarUrl = freezed,
  }) {
    return _then(MessageUserDetailModel(
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      surname: null == surname
          ? _self.surname
          : surname // ignore: cast_nullable_to_non_nullable
              as String,
      nickname: null == nickname
          ? _self.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String,
      avatarUrl: freezed == avatarUrl
          ? _self.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [MessageUserDetailModel].
extension MessageUserDetailModelPatterns on MessageUserDetailModel {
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
    TResult Function(_MessageUserDetailModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MessageUserDetailModel() when $default != null:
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
    TResult Function(_MessageUserDetailModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MessageUserDetailModel():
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
    TResult? Function(_MessageUserDetailModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MessageUserDetailModel() when $default != null:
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
            @JsonKey(name: 'name') String name,
            @JsonKey(name: 'surname') String surname,
            @JsonKey(name: 'nickname') String nickname,
            @JsonKey(name: 'avatar_url') String? avatarUrl)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MessageUserDetailModel() when $default != null:
        return $default(
            _that.name, _that.surname, _that.nickname, _that.avatarUrl);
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
            @JsonKey(name: 'name') String name,
            @JsonKey(name: 'surname') String surname,
            @JsonKey(name: 'nickname') String nickname,
            @JsonKey(name: 'avatar_url') String? avatarUrl)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MessageUserDetailModel():
        return $default(
            _that.name, _that.surname, _that.nickname, _that.avatarUrl);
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
            @JsonKey(name: 'name') String name,
            @JsonKey(name: 'surname') String surname,
            @JsonKey(name: 'nickname') String nickname,
            @JsonKey(name: 'avatar_url') String? avatarUrl)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MessageUserDetailModel() when $default != null:
        return $default(
            _that.name, _that.surname, _that.nickname, _that.avatarUrl);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MessageUserDetailModel implements MessageUserDetailModel {
  const _MessageUserDetailModel(
      {@JsonKey(name: 'name') required this.name,
      @JsonKey(name: 'surname') required this.surname,
      @JsonKey(name: 'nickname') required this.nickname,
      @JsonKey(name: 'avatar_url') this.avatarUrl});
  factory _MessageUserDetailModel.fromJson(Map<String, dynamic> json) =>
      _$MessageUserDetailModelFromJson(json);

  @override
  @JsonKey(name: 'name')
  final String name;
  @override
  @JsonKey(name: 'surname')
  final String surname;
  @override
  @JsonKey(name: 'nickname')
  final String nickname;
  @override
  @JsonKey(name: 'avatar_url')
  final String? avatarUrl;

  /// Create a copy of MessageUserDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MessageUserDetailModelCopyWith<_MessageUserDetailModel> get copyWith =>
      __$MessageUserDetailModelCopyWithImpl<_MessageUserDetailModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MessageUserDetailModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MessageUserDetailModel &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.surname, surname) || other.surname == surname) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, name, surname, nickname, avatarUrl);
  }

  @override
  String toString() {
    return 'MessageUserDetailModel(name: $name, surname: $surname, nickname: $nickname, avatarUrl: $avatarUrl)';
  }
}

/// @nodoc
abstract mixin class _$MessageUserDetailModelCopyWith<$Res>
    implements $MessageUserDetailModelCopyWith<$Res> {
  factory _$MessageUserDetailModelCopyWith(_MessageUserDetailModel value,
          $Res Function(_MessageUserDetailModel) _then) =
      __$MessageUserDetailModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'name') String name,
      @JsonKey(name: 'surname') String surname,
      @JsonKey(name: 'nickname') String nickname,
      @JsonKey(name: 'avatar_url') String? avatarUrl});
}

/// @nodoc
class __$MessageUserDetailModelCopyWithImpl<$Res>
    implements _$MessageUserDetailModelCopyWith<$Res> {
  __$MessageUserDetailModelCopyWithImpl(this._self, this._then);

  final _MessageUserDetailModel _self;
  final $Res Function(_MessageUserDetailModel) _then;

  /// Create a copy of MessageUserDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = null,
    Object? surname = null,
    Object? nickname = null,
    Object? avatarUrl = freezed,
  }) {
    return _then(_MessageUserDetailModel(
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      surname: null == surname
          ? _self.surname
          : surname // ignore: cast_nullable_to_non_nullable
              as String,
      nickname: null == nickname
          ? _self.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String,
      avatarUrl: freezed == avatarUrl
          ? _self.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
