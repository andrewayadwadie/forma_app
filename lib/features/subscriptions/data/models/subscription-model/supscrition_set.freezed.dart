// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'supscrition_set.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SubscriptionSet _$SubscriptionSetFromJson(Map<String, dynamic> json) {
  return _SubscriptionSet.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionSet {
  @JsonKey(name: "_id")
  String get id => throw _privateConstructorUsedError;
  int get setNumber => throw _privateConstructorUsedError;
  int get weight => throw _privateConstructorUsedError;
  int get reps => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionSet to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionSet
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionSetCopyWith<SubscriptionSet> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionSetCopyWith<$Res> {
  factory $SubscriptionSetCopyWith(
    SubscriptionSet value,
    $Res Function(SubscriptionSet) then,
  ) = _$SubscriptionSetCopyWithImpl<$Res, SubscriptionSet>;
  @useResult
  $Res call({
    @JsonKey(name: "_id") String id,
    int setNumber,
    int weight,
    int reps,
  });
}

/// @nodoc
class _$SubscriptionSetCopyWithImpl<$Res, $Val extends SubscriptionSet>
    implements $SubscriptionSetCopyWith<$Res> {
  _$SubscriptionSetCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionSet
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? setNumber = null,
    Object? weight = null,
    Object? reps = null,
  }) {
    return _then(
      _value.copyWith(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        setNumber: null == setNumber
            ? _value.setNumber
            : setNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        weight: null == weight
            ? _value.weight
            : weight // ignore: cast_nullable_to_non_nullable
                  as int,
        reps: null == reps
            ? _value.reps
            : reps // ignore: cast_nullable_to_non_nullable
                  as int,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionSetImplCopyWith<$Res>
    implements $SubscriptionSetCopyWith<$Res> {
  factory _$$SubscriptionSetImplCopyWith(
    _$SubscriptionSetImpl value,
    $Res Function(_$SubscriptionSetImpl) then,
  ) = __$$SubscriptionSetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: "_id") String id,
    int setNumber,
    int weight,
    int reps,
  });
}

/// @nodoc
class __$$SubscriptionSetImplCopyWithImpl<$Res>
    extends _$SubscriptionSetCopyWithImpl<$Res, _$SubscriptionSetImpl>
    implements _$$SubscriptionSetImplCopyWith<$Res> {
  __$$SubscriptionSetImplCopyWithImpl(
    _$SubscriptionSetImpl _value,
    $Res Function(_$SubscriptionSetImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionSet
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? setNumber = null,
    Object? weight = null,
    Object? reps = null,
  }) {
    return _then(
      _$SubscriptionSetImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        setNumber: null == setNumber
            ? _value.setNumber
            : setNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        weight: null == weight
            ? _value.weight
            : weight // ignore: cast_nullable_to_non_nullable
                  as int,
        reps: null == reps
            ? _value.reps
            : reps // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionSetImpl extends _SubscriptionSet {
  const _$SubscriptionSetImpl({
    @JsonKey(name: "_id") required this.id,
    this.setNumber = 0,
    this.weight = 0,
    this.reps = 0,
  }) : super._();

  factory _$SubscriptionSetImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionSetImplFromJson(json);

  @override
  @JsonKey(name: "_id")
  final String id;
  @override
  @JsonKey()
  final int setNumber;
  @override
  @JsonKey()
  final int weight;
  @override
  @JsonKey()
  final int reps;

  @override
  String toString() {
    return 'SubscriptionSet(id: $id, setNumber: $setNumber, weight: $weight, reps: $reps)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionSetImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.setNumber, setNumber) ||
                other.setNumber == setNumber) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.reps, reps) || other.reps == reps));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, setNumber, weight, reps);

  /// Create a copy of SubscriptionSet
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionSetImplCopyWith<_$SubscriptionSetImpl> get copyWith =>
      __$$SubscriptionSetImplCopyWithImpl<_$SubscriptionSetImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionSetImplToJson(this);
  }
}

abstract class _SubscriptionSet extends SubscriptionSet {
  const factory _SubscriptionSet({
    @JsonKey(name: "_id") required String id,
    int setNumber,
    int weight,
    int reps,
  }) = _$SubscriptionSetImpl;
  const _SubscriptionSet._() : super._();

  factory _SubscriptionSet.fromJson(Map<String, dynamic> json) =
      _$SubscriptionSetImpl.fromJson;

  @override
  @JsonKey(name: "_id")
  String get id;
  @override
  int get setNumber;
  @override
  int get weight;
  @override
  int get reps;

  /// Create a copy of SubscriptionSet
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionSetImplCopyWith<_$SubscriptionSetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
