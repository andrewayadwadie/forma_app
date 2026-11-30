// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_completed_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WorkoutsCompletedModel _$WorkoutsCompletedModelFromJson(
  Map<String, dynamic> json,
) {
  return _WorkoutsCompletedModel.fromJson(json);
}

/// @nodoc
mixin _$WorkoutsCompletedModel {
  int get weekNumber => throw _privateConstructorUsedError;
  int get dayNumber => throw _privateConstructorUsedError;
  int get circuitIndex => throw _privateConstructorUsedError;
  int get workoutIndex => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;
  List<WorkoutSetModel> get sets => throw _privateConstructorUsedError;
  @JsonKey(name: "_id")
  String get id => throw _privateConstructorUsedError;

  /// Serializes this WorkoutsCompletedModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkoutsCompletedModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkoutsCompletedModelCopyWith<WorkoutsCompletedModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutsCompletedModelCopyWith<$Res> {
  factory $WorkoutsCompletedModelCopyWith(
    WorkoutsCompletedModel value,
    $Res Function(WorkoutsCompletedModel) then,
  ) = _$WorkoutsCompletedModelCopyWithImpl<$Res, WorkoutsCompletedModel>;
  @useResult
  $Res call({
    int weekNumber,
    int dayNumber,
    int circuitIndex,
    int workoutIndex,
    bool isCompleted,
    List<WorkoutSetModel> sets,
    @JsonKey(name: "_id") String id,
  });
}

/// @nodoc
class _$WorkoutsCompletedModelCopyWithImpl<
  $Res,
  $Val extends WorkoutsCompletedModel
>
    implements $WorkoutsCompletedModelCopyWith<$Res> {
  _$WorkoutsCompletedModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutsCompletedModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekNumber = null,
    Object? dayNumber = null,
    Object? circuitIndex = null,
    Object? workoutIndex = null,
    Object? isCompleted = null,
    Object? sets = null,
    Object? id = null,
  }) {
    return _then(
      _value.copyWith(
        weekNumber: null == weekNumber
            ? _value.weekNumber
            : weekNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        dayNumber: null == dayNumber
            ? _value.dayNumber
            : dayNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        circuitIndex: null == circuitIndex
            ? _value.circuitIndex
            : circuitIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        workoutIndex: null == workoutIndex
            ? _value.workoutIndex
            : workoutIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        isCompleted: null == isCompleted
            ? _value.isCompleted
            : isCompleted // ignore: cast_nullable_to_non_nullable
                  as bool,
        sets: null == sets
            ? _value.sets
            : sets // ignore: cast_nullable_to_non_nullable
                  as List<WorkoutSetModel>,
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WorkoutsCompletedModelImplCopyWith<$Res>
    implements $WorkoutsCompletedModelCopyWith<$Res> {
  factory _$$WorkoutsCompletedModelImplCopyWith(
    _$WorkoutsCompletedModelImpl value,
    $Res Function(_$WorkoutsCompletedModelImpl) then,
  ) = __$$WorkoutsCompletedModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int weekNumber,
    int dayNumber,
    int circuitIndex,
    int workoutIndex,
    bool isCompleted,
    List<WorkoutSetModel> sets,
    @JsonKey(name: "_id") String id,
  });
}

/// @nodoc
class __$$WorkoutsCompletedModelImplCopyWithImpl<$Res>
    extends
        _$WorkoutsCompletedModelCopyWithImpl<$Res, _$WorkoutsCompletedModelImpl>
    implements _$$WorkoutsCompletedModelImplCopyWith<$Res> {
  __$$WorkoutsCompletedModelImplCopyWithImpl(
    _$WorkoutsCompletedModelImpl _value,
    $Res Function(_$WorkoutsCompletedModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkoutsCompletedModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekNumber = null,
    Object? dayNumber = null,
    Object? circuitIndex = null,
    Object? workoutIndex = null,
    Object? isCompleted = null,
    Object? sets = null,
    Object? id = null,
  }) {
    return _then(
      _$WorkoutsCompletedModelImpl(
        weekNumber: null == weekNumber
            ? _value.weekNumber
            : weekNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        dayNumber: null == dayNumber
            ? _value.dayNumber
            : dayNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        circuitIndex: null == circuitIndex
            ? _value.circuitIndex
            : circuitIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        workoutIndex: null == workoutIndex
            ? _value.workoutIndex
            : workoutIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        isCompleted: null == isCompleted
            ? _value.isCompleted
            : isCompleted // ignore: cast_nullable_to_non_nullable
                  as bool,
        sets: null == sets
            ? _value._sets
            : sets // ignore: cast_nullable_to_non_nullable
                  as List<WorkoutSetModel>,
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkoutsCompletedModelImpl implements _WorkoutsCompletedModel {
  const _$WorkoutsCompletedModelImpl({
    required this.weekNumber,
    required this.dayNumber,
    required this.circuitIndex,
    required this.workoutIndex,
    required this.isCompleted,
    required List<WorkoutSetModel> sets,
    @JsonKey(name: "_id") required this.id,
  }) : _sets = sets;

  factory _$WorkoutsCompletedModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkoutsCompletedModelImplFromJson(json);

  @override
  final int weekNumber;
  @override
  final int dayNumber;
  @override
  final int circuitIndex;
  @override
  final int workoutIndex;
  @override
  final bool isCompleted;
  final List<WorkoutSetModel> _sets;
  @override
  List<WorkoutSetModel> get sets {
    if (_sets is EqualUnmodifiableListView) return _sets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sets);
  }

  @override
  @JsonKey(name: "_id")
  final String id;

  @override
  String toString() {
    return 'WorkoutsCompletedModel(weekNumber: $weekNumber, dayNumber: $dayNumber, circuitIndex: $circuitIndex, workoutIndex: $workoutIndex, isCompleted: $isCompleted, sets: $sets, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutsCompletedModelImpl &&
            (identical(other.weekNumber, weekNumber) ||
                other.weekNumber == weekNumber) &&
            (identical(other.dayNumber, dayNumber) ||
                other.dayNumber == dayNumber) &&
            (identical(other.circuitIndex, circuitIndex) ||
                other.circuitIndex == circuitIndex) &&
            (identical(other.workoutIndex, workoutIndex) ||
                other.workoutIndex == workoutIndex) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            const DeepCollectionEquality().equals(other._sets, _sets) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    weekNumber,
    dayNumber,
    circuitIndex,
    workoutIndex,
    isCompleted,
    const DeepCollectionEquality().hash(_sets),
    id,
  );

  /// Create a copy of WorkoutsCompletedModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutsCompletedModelImplCopyWith<_$WorkoutsCompletedModelImpl>
  get copyWith =>
      __$$WorkoutsCompletedModelImplCopyWithImpl<_$WorkoutsCompletedModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkoutsCompletedModelImplToJson(this);
  }
}

abstract class _WorkoutsCompletedModel implements WorkoutsCompletedModel {
  const factory _WorkoutsCompletedModel({
    required int weekNumber,
    required int dayNumber,
    required int circuitIndex,
    required int workoutIndex,
    required bool isCompleted,
    required List<WorkoutSetModel> sets,
    @JsonKey(name: "_id") required String id,
  }) = _$WorkoutsCompletedModelImpl;

  factory _WorkoutsCompletedModel.fromJson(Map<String, dynamic> json) =
      _$WorkoutsCompletedModelImpl.fromJson;

  @override
  int get weekNumber;
  @override
  int get dayNumber;
  @override
  int get circuitIndex;
  @override
  int get workoutIndex;
  @override
  bool get isCompleted;
  @override
  List<WorkoutSetModel> get sets;
  @override
  @JsonKey(name: "_id")
  String get id;

  /// Create a copy of WorkoutsCompletedModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkoutsCompletedModelImplCopyWith<_$WorkoutsCompletedModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
