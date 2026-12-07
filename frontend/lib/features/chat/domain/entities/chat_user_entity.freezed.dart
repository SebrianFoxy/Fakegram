// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_user_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatUserEntity {
  String get id;
  String get name;
  String get surname;
  String get nickname;
  String get email;
  bool get approved;
  String? get bio;
  String? get avatarUrl;
  bool get isOnline;
  DateTime? get lastSeen;
  DateTime? get createdAt;
  DateTime? get updatedAt;

  /// Create a copy of ChatUserEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChatUserEntityCopyWith<ChatUserEntity> get copyWith =>
      _$ChatUserEntityCopyWithImpl<ChatUserEntity>(
          this as ChatUserEntity, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as ChatUserEntity;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatUserEntity &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.surname, _this.surname) ||
                other.surname == _this.surname) &&
            (identical(other.nickname, _this.nickname) ||
                other.nickname == _this.nickname) &&
            (identical(other.email, _this.email) ||
                other.email == _this.email) &&
            (identical(other.approved, _this.approved) ||
                other.approved == _this.approved) &&
            (identical(other.bio, _this.bio) || other.bio == _this.bio) &&
            (identical(other.avatarUrl, _this.avatarUrl) ||
                other.avatarUrl == _this.avatarUrl) &&
            (identical(other.isOnline, _this.isOnline) ||
                other.isOnline == _this.isOnline) &&
            (identical(other.lastSeen, _this.lastSeen) ||
                other.lastSeen == _this.lastSeen) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt));
  }

  @override
  int get hashCode {
    final _this = this as ChatUserEntity;
    return Object.hash(
        runtimeType,
        _this.id,
        _this.name,
        _this.surname,
        _this.nickname,
        _this.email,
        _this.approved,
        _this.bio,
        _this.avatarUrl,
        _this.isOnline,
        _this.lastSeen,
        _this.createdAt,
        _this.updatedAt);
  }

  @override
  String toString() {
    final _this = this as ChatUserEntity;
    return 'ChatUserEntity(id: ${_this.id}, name: ${_this.name}, surname: ${_this.surname}, nickname: ${_this.nickname}, email: ${_this.email}, approved: ${_this.approved}, bio: ${_this.bio}, avatarUrl: ${_this.avatarUrl}, isOnline: ${_this.isOnline}, lastSeen: ${_this.lastSeen}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
  }
}

/// @nodoc
abstract mixin class $ChatUserEntityCopyWith<$Res> {
  factory $ChatUserEntityCopyWith(
          ChatUserEntity value, $Res Function(ChatUserEntity) _then) =
      _$ChatUserEntityCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String name,
      String surname,
      String nickname,
      String email,
      bool approved,
      String? bio,
      String? avatarUrl,
      bool isOnline,
      DateTime? lastSeen,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$ChatUserEntityCopyWithImpl<$Res>
    implements $ChatUserEntityCopyWith<$Res> {
  _$ChatUserEntityCopyWithImpl(this._self, this._then);

  final ChatUserEntity _self;
  final $Res Function(ChatUserEntity) _then;

  /// Create a copy of ChatUserEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? surname = null,
    Object? nickname = null,
    Object? email = null,
    Object? approved = null,
    Object? bio = freezed,
    Object? avatarUrl = freezed,
    Object? isOnline = null,
    Object? lastSeen = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(ChatUserEntity(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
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
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      approved: null == approved
          ? _self.approved
          : approved // ignore: cast_nullable_to_non_nullable
              as bool,
      bio: freezed == bio
          ? _self.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _self.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isOnline: null == isOnline
          ? _self.isOnline
          : isOnline // ignore: cast_nullable_to_non_nullable
              as bool,
      lastSeen: freezed == lastSeen
          ? _self.lastSeen
          : lastSeen // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ChatUserEntity].
extension ChatUserEntityPatterns on ChatUserEntity {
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
    TResult Function(_ChatUserEntity value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChatUserEntity() when $default != null:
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
    TResult Function(_ChatUserEntity value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatUserEntity():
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
    TResult? Function(_ChatUserEntity value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatUserEntity() when $default != null:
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
            String id,
            String name,
            String surname,
            String nickname,
            String email,
            bool approved,
            String? bio,
            String? avatarUrl,
            bool isOnline,
            DateTime? lastSeen,
            DateTime? createdAt,
            DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChatUserEntity() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.surname,
            _that.nickname,
            _that.email,
            _that.approved,
            _that.bio,
            _that.avatarUrl,
            _that.isOnline,
            _that.lastSeen,
            _that.createdAt,
            _that.updatedAt);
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
            String id,
            String name,
            String surname,
            String nickname,
            String email,
            bool approved,
            String? bio,
            String? avatarUrl,
            bool isOnline,
            DateTime? lastSeen,
            DateTime? createdAt,
            DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatUserEntity():
        return $default(
            _that.id,
            _that.name,
            _that.surname,
            _that.nickname,
            _that.email,
            _that.approved,
            _that.bio,
            _that.avatarUrl,
            _that.isOnline,
            _that.lastSeen,
            _that.createdAt,
            _that.updatedAt);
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
            String id,
            String name,
            String surname,
            String nickname,
            String email,
            bool approved,
            String? bio,
            String? avatarUrl,
            bool isOnline,
            DateTime? lastSeen,
            DateTime? createdAt,
            DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatUserEntity() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.surname,
            _that.nickname,
            _that.email,
            _that.approved,
            _that.bio,
            _that.avatarUrl,
            _that.isOnline,
            _that.lastSeen,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ChatUserEntity extends ChatUserEntity {
  const _ChatUserEntity(
      {required this.id,
      this.name = '',
      this.surname = '',
      this.nickname = '',
      this.email = '',
      this.approved = false,
      this.bio,
      this.avatarUrl,
      this.isOnline = false,
      this.lastSeen,
      this.createdAt,
      this.updatedAt})
      : super._();

  @override
  final String id;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String surname;
  @override
  @JsonKey()
  final String nickname;
  @override
  @JsonKey()
  final String email;
  @override
  @JsonKey()
  final bool approved;
  @override
  final String? bio;
  @override
  final String? avatarUrl;
  @override
  @JsonKey()
  final bool isOnline;
  @override
  final DateTime? lastSeen;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  /// Create a copy of ChatUserEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChatUserEntityCopyWith<_ChatUserEntity> get copyWith =>
      __$ChatUserEntityCopyWithImpl<_ChatUserEntity>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChatUserEntity &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.surname, surname) || other.surname == surname) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.approved, approved) ||
                other.approved == approved) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.isOnline, isOnline) ||
                other.isOnline == isOnline) &&
            (identical(other.lastSeen, lastSeen) ||
                other.lastSeen == lastSeen) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, id, name, surname, nickname, email,
        approved, bio, avatarUrl, isOnline, lastSeen, createdAt, updatedAt);
  }

  @override
  String toString() {
    return 'ChatUserEntity(id: $id, name: $name, surname: $surname, nickname: $nickname, email: $email, approved: $approved, bio: $bio, avatarUrl: $avatarUrl, isOnline: $isOnline, lastSeen: $lastSeen, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$ChatUserEntityCopyWith<$Res>
    implements $ChatUserEntityCopyWith<$Res> {
  factory _$ChatUserEntityCopyWith(
          _ChatUserEntity value, $Res Function(_ChatUserEntity) _then) =
      __$ChatUserEntityCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String surname,
      String nickname,
      String email,
      bool approved,
      String? bio,
      String? avatarUrl,
      bool isOnline,
      DateTime? lastSeen,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$ChatUserEntityCopyWithImpl<$Res>
    implements _$ChatUserEntityCopyWith<$Res> {
  __$ChatUserEntityCopyWithImpl(this._self, this._then);

  final _ChatUserEntity _self;
  final $Res Function(_ChatUserEntity) _then;

  /// Create a copy of ChatUserEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? surname = null,
    Object? nickname = null,
    Object? email = null,
    Object? approved = null,
    Object? bio = freezed,
    Object? avatarUrl = freezed,
    Object? isOnline = null,
    Object? lastSeen = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_ChatUserEntity(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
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
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      approved: null == approved
          ? _self.approved
          : approved // ignore: cast_nullable_to_non_nullable
              as bool,
      bio: freezed == bio
          ? _self.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _self.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isOnline: null == isOnline
          ? _self.isOnline
          : isOnline // ignore: cast_nullable_to_non_nullable
              as bool,
      lastSeen: freezed == lastSeen
          ? _self.lastSeen
          : lastSeen // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
