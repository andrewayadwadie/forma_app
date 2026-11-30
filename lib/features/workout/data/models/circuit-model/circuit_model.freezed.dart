// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'circuit_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CircuitModel _$CircuitModelFromJson(Map<String, dynamic> json) {
  return _CircuitModel.fromJson(json);
}

/// @nodoc
mixin _$CircuitModel {
  @HiveField(0)
  @JsonKey(name: "_id")
  String? get id => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get name => throw _privateConstructorUsedError;
  @HiveField(2)
  String? get label => throw _privateConstructorUsedError;
  @HiveField(3)
  bool get isNormalSet => throw _privateConstructorUsedError;
  @HiveField(4)
  String? get createdAt => throw _privateConstructorUsedError;
  @HiveField(5)
  String? get updatedAt => throw _privateConstructorUsedError;
  @HiveField(6)
  @JsonKey(name: "workouts")
  List<ExerciseModel> get exerciseList => throw _privateConstructorUsedError;

  /// Serializes this CircuitModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CircuitModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CircuitModelCopyWith<CircuitModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CircuitModelCopyWith<$Res> {
  factory $CircuitModelCopyWith(
    CircuitModel value,
    $Res Function(CircuitModel) then,
  ) = _$CircuitModelCopyWithImpl<$Res, CircuitModel>;
  @useResult
  $Res call({
    @HiveField(0) @JsonKey(name: "_id") String? id,
    @HiveField(1) String? name,
    @HiveField(2) String? label,
    @HiveField(3) bool isNormalSet,
    @HiveField(4) String? createdAt,
    @HiveField(5) String? updatedAt,
    @HiveField(6) @JsonKey(name: "workouts") List<ExerciseModel> exerciseList,
  });
}

/// @nodoc
class _$CircuitModelCopyWithImpl<$Res, $Val extends CircuitModel>
    implements $CircuitModelCopyWith<$Res> {
  _$CircuitModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CircuitModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? label = freezed,
    Object? isNormalSet = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? exerciseList = null,
  }) {
    return _then(
      _value.copyWith(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        label: freezed == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String?,
        isNormalSet: null == isNormalSet
            ? _value.isNormalSet
            : isNormalSet // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        exerciseList: null == exerciseList
            ? _value.exerciseList
            : exerciseList // ignore: cast_nullable_to_non_nullable
                  as List<ExerciseModel>,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CircuitModelImplCopyWith<$Res>
    implements $CircuitModelCopyWith<$Res> {
  factory _$$CircuitModelImplCopyWith(
    _$CircuitModelImpl value,
    $Res Function(_$CircuitModelImpl) then,
  ) = __$$CircuitModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @HiveField(0) @JsonKey(name: "_id") String? id,
    @HiveField(1) String? name,
    @HiveField(2) String? label,
    @HiveField(3) bool isNormalSet,
    @HiveField(4) String? createdAt,
    @HiveField(5) String? updatedAt,
    @HiveField(6) @JsonKey(name: "workouts") List<ExerciseModel> exerciseList,
  });
}

/// @nodoc
class __$$CircuitModelImplCopyWithImpl<$Res>
    extends _$CircuitModelCopyWithImpl<$Res, _$CircuitModelImpl>
    implements _$$CircuitModelImplCopyWith<$Res> {
  __$$CircuitModelImplCopyWithImpl(
    _$CircuitModelImpl _value,
    $Res Function(_$CircuitModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CircuitModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? label = freezed,
    Object? isNormalSet = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? exerciseList = null,
  }) {
    return _then(
      _$CircuitModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        label: freezed == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String?,
        isNormalSet: null == isNormalSet
            ? _value.isNormalSet
            : isNormalSet // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        exerciseList: null == exerciseList
            ? _value._exerciseList
            : exerciseList // ignore: cast_nullable_to_non_nullable
                  as List<ExerciseModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CircuitModelImpl extends _CircuitModel {
  const _$CircuitModelImpl({
    @HiveField(0) @JsonKey(name: "_id") this.id,
    @HiveField(1) this.name,
    @HiveField(2) this.label,
    @HiveField(3) this.isNormalSet = false,
    @HiveField(4) this.createdAt = "created_at",
    @HiveField(5) this.updatedAt = "updated_at",
    @HiveField(6)
    @JsonKey(name: "workouts")
    List<ExerciseModel> exerciseList = const [],
  }) : _exerciseList = exerciseList,
       super._();

  factory _$CircuitModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CircuitModelImplFromJson(json);

  @override
  @HiveField(0)
  @JsonKey(name: "_id")
  final String? id;
  @override
  @HiveField(1)
  final String? name;
  @override
  @HiveField(2)
  final String? label;
  @override
  @JsonKey()
  @HiveField(3)
  final bool isNormalSet;
  @override
  @JsonKey()
  @HiveField(4)
  final String? createdAt;
  @override
  @JsonKey()
  @HiveField(5)
  final String? updatedAt;
  final List<ExerciseModel> _exerciseList;
  @override
  @HiveField(6)
  @JsonKey(name: "workouts")
  List<ExerciseModel> get exerciseList {
    if (_exerciseList is EqualUnmodifiableListView) return _exerciseList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_exerciseList);
  }

  @override
  String toString() {
    return 'CircuitModel(id: $id, name: $name, label: $label, isNormalSet: $isNormalSet, createdAt: $createdAt, updatedAt: $updatedAt, exerciseList: $exerciseList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CircuitModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.isNormalSet, isNormalSet) ||
                other.isNormalSet == isNormalSet) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(
              other._exerciseList,
              _exerciseList,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    label,
    isNormalSet,
    createdAt,
    updatedAt,
    const DeepCollectionEquality().hash(_exerciseList),
  );

  /// Create a copy of CircuitModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CircuitModelImplCopyWith<_$CircuitModelImpl> get copyWith =>
      __$$CircuitModelImplCopyWithImpl<_$CircuitModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CircuitModelImplToJson(this);
  }
}

abstract class _CircuitModel extends CircuitModel {
  const factory _CircuitModel({
    @HiveField(0) @JsonKey(name: "_id") String? id,
    @HiveField(1) String? name,
    @HiveField(2) String? label,
    @HiveField(3) bool isNormalSet,
    @HiveField(4) String? createdAt,
    @HiveField(5) String? updatedAt,
    @HiveField(6) @JsonKey(name: "workouts") List<ExerciseModel> exerciseList,
  }) = _$CircuitModelImpl;
  const _CircuitModel._() : super._();

  factory _CircuitModel.fromJson(Map<String, dynamic> json) =
      _$CircuitModelImpl.fromJson;

  @override
  @HiveField(0)
  @JsonKey(name: "_id")
  String? get id;
  @override
  @HiveField(1)
  String? get name;
  @override
  @HiveField(2)
  String? get label;
  @override
  @HiveField(3)
  bool get isNormalSet;
  @override
  @HiveField(4)
  String? get createdAt;
  @override
  @HiveField(5)
  String? get updatedAt;
  @override
  @HiveField(6)
  @JsonKey(name: "workouts")
  List<ExerciseModel> get exerciseList;

  /// Create a copy of CircuitModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CircuitModelImplCopyWith<_$CircuitModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
