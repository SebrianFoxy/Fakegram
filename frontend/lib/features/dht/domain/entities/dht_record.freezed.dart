// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dht_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DhtRecord {
  String get key;
  String get value;
  String get publisherId;
  DateTime get expiresAt;
  int get sequence;

  /// Create a copy of DhtRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DhtRecordCopyWith<DhtRecord> get copyWith =>
      _$DhtRecordCopyWithImpl<DhtRecord>(this as DhtRecord, _$identity);

  /// Serializes this DhtRecord to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as DhtRecord;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DhtRecord &&
            (identical(other.key, _this.key) || other.key == _this.key) &&
            (identical(other.value, _this.value) ||
                other.value == _this.value) &&
            (identical(other.publisherId, _this.publisherId) ||
                other.publisherId == _this.publisherId) &&
            (identical(other.expiresAt, _this.expiresAt) ||
                other.expiresAt == _this.expiresAt) &&
            (identical(other.sequence, _this.sequence) ||
                other.sequence == _this.sequence));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as DhtRecord;
    return Object.hash(runtimeType, _this.key, _this.value, _this.publisherId,
        _this.expiresAt, _this.sequence);
  }

  @override
  String toString() {
    final _this = this as DhtRecord;
    return 'DhtRecord(key: ${_this.key}, value: ${_this.value}, publisherId: ${_this.publisherId}, expiresAt: ${_this.expiresAt}, sequence: ${_this.sequence})';
  }
}

/// @nodoc
abstract mixin class $DhtRecordCopyWith<$Res> {
  factory $DhtRecordCopyWith(DhtRecord value, $Res Function(DhtRecord) _then) =
      _$DhtRecordCopyWithImpl;
  @useResult
  $Res call(
      {String key,
      String value,
      String publisherId,
      DateTime expiresAt,
      int sequence});
}

/// @nodoc
class _$DhtRecordCopyWithImpl<$Res> implements $DhtRecordCopyWith<$Res> {
  _$DhtRecordCopyWithImpl(this._self, this._then);

  final DhtRecord _self;
  final $Res Function(DhtRecord) _then;

  /// Create a copy of DhtRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? value = null,
    Object? publisherId = null,
    Object? expiresAt = null,
    Object? sequence = null,
  }) {
    return _then(DhtRecord(
      key: null == key
          ? _self.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      publisherId: null == publisherId
          ? _self.publisherId
          : publisherId // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: null == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sequence: null == sequence
          ? _self.sequence
          : sequence // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [DhtRecord].
extension DhtRecordPatterns on DhtRecord {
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
    TResult Function(_DhtRecord value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DhtRecord() when $default != null:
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
    TResult Function(_DhtRecord value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DhtRecord():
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
    TResult? Function(_DhtRecord value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DhtRecord() when $default != null:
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
    TResult Function(String key, String value, String publisherId,
            DateTime expiresAt, int sequence)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DhtRecord() when $default != null:
        return $default(_that.key, _that.value, _that.publisherId,
            _that.expiresAt, _that.sequence);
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
    TResult Function(String key, String value, String publisherId,
            DateTime expiresAt, int sequence)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DhtRecord():
        return $default(_that.key, _that.value, _that.publisherId,
            _that.expiresAt, _that.sequence);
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
    TResult? Function(String key, String value, String publisherId,
            DateTime expiresAt, int sequence)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DhtRecord() when $default != null:
        return $default(_that.key, _that.value, _that.publisherId,
            _that.expiresAt, _that.sequence);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _DhtRecord extends DhtRecord {
  const _DhtRecord(
      {required this.key,
      required this.value,
      required this.publisherId,
      required this.expiresAt,
      this.sequence = 0})
      : super._();
  factory _DhtRecord.fromJson(Map<String, dynamic> json) =>
      _$DhtRecordFromJson(json);

  @override
  final String key;
  @override
  final String value;
  @override
  final String publisherId;
  @override
  final DateTime expiresAt;
  @override
  @JsonKey()
  final int sequence;

  /// Create a copy of DhtRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DhtRecordCopyWith<_DhtRecord> get copyWith =>
      __$DhtRecordCopyWithImpl<_DhtRecord>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DhtRecordToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DhtRecord &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.publisherId, publisherId) ||
                other.publisherId == publisherId) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.sequence, sequence) ||
                other.sequence == sequence));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType, key, value, publisherId, expiresAt, sequence);
  }

  @override
  String toString() {
    return 'DhtRecord(key: $key, value: $value, publisherId: $publisherId, expiresAt: $expiresAt, sequence: $sequence)';
  }
}

/// @nodoc
abstract mixin class _$DhtRecordCopyWith<$Res>
    implements $DhtRecordCopyWith<$Res> {
  factory _$DhtRecordCopyWith(
          _DhtRecord value, $Res Function(_DhtRecord) _then) =
      __$DhtRecordCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String key,
      String value,
      String publisherId,
      DateTime expiresAt,
      int sequence});
}

/// @nodoc
class __$DhtRecordCopyWithImpl<$Res> implements _$DhtRecordCopyWith<$Res> {
  __$DhtRecordCopyWithImpl(this._self, this._then);

  final _DhtRecord _self;
  final $Res Function(_DhtRecord) _then;

  /// Create a copy of DhtRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? key = null,
    Object? value = null,
    Object? publisherId = null,
    Object? expiresAt = null,
    Object? sequence = null,
  }) {
    return _then(_DhtRecord(
      key: null == key
          ? _self.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      publisherId: null == publisherId
          ? _self.publisherId
          : publisherId // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: null == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sequence: null == sequence
          ? _self.sequence
          : sequence // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
