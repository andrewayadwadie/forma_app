// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'log_weight_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LogWeightEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            List<int> reps,
            int setsLength,
            List<ExerciseModel> exerciseList)
        started,
    required TResult Function(int index, int weight) updateWeight,
    required TResult Function() updateStates,
    required TResult Function(int weekNumber, int dayNumber, int circuitIndex,
            int workoutIndex, String subscriptionId)
        submitWeights,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            List<int> reps,
            int setsLength,
            List<ExerciseModel> exerciseList)?
        started,
    TResult? Function(int index, int weight)? updateWeight,
    TResult? Function()? updateStates,
    TResult? Function(int weekNumber, int dayNumber, int circuitIndex,
            int workoutIndex, String subscriptionId)?
        submitWeights,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            List<int> reps,
            int setsLength,
            List<ExerciseModel> exerciseList)?
        started,
    TResult Function(int index, int weight)? updateWeight,
    TResult Function()? updateStates,
    TResult Function(int weekNumber, int dayNumber, int circuitIndex,
            int workoutIndex, String subscriptionId)?
        submitWeights,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_UpdateWeight value) updateWeight,
    required TResult Function(_UpdateStates value) updateStates,
    required TResult Function(_SubmitWeights value) submitWeights,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateWeight value)? updateWeight,
    TResult? Function(_UpdateStates value)? updateStates,
    TResult? Function(_SubmitWeights value)? submitWeights,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateWeight value)? updateWeight,
    TResult Function(_UpdateStates value)? updateStates,
    TResult Function(_SubmitWeights value)? submitWeights,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LogWeightEventCopyWith<$Res> {
  factory $LogWeightEventCopyWith(
          LogWeightEvent value, $Res Function(LogWeightEvent) then) =
      _$LogWeightEventCopyWithImpl<$Res, LogWeightEvent>;
}

/// @nodoc
class _$LogWeightEventCopyWithImpl<$Res, $Val extends LogWeightEvent>
    implements $LogWeightEventCopyWith<$Res> {
  _$LogWeightEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LogWeightEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
          _$StartedImpl value, $Res Function(_$StartedImpl) then) =
      __$$StartedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
      int weekNumber,
      int dayNumber,
      int circuitIndex,
      int workoutIndex,
      List<int> reps,
      int setsLength,
      List<ExerciseModel> exerciseList});
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$LogWeightEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
      _$StartedImpl _value, $Res Function(_$StartedImpl) _then)
      : super(_value, _then);

  /// Create a copy of LogWeightEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subscriptionWorkoutCompleted = null,
    Object? weekNumber = null,
    Object? dayNumber = null,
    Object? circuitIndex = null,
    Object? workoutIndex = null,
    Object? reps = null,
    Object? setsLength = null,
    Object? exerciseList = null,
  }) {
    return _then(_$StartedImpl(
      null == subscriptionWorkoutCompleted
          ? _value._subscriptionWorkoutCompleted
          : subscriptionWorkoutCompleted // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionWorkoutCompleted>,
      null == weekNumber
          ? _value.weekNumber
          : weekNumber // ignore: cast_nullable_to_non_nullable
              as int,
      null == dayNumber
          ? _value.dayNumber
          : dayNumber // ignore: cast_nullable_to_non_nullable
              as int,
      null == circuitIndex
          ? _value.circuitIndex
          : circuitIndex // ignore: cast_nullable_to_non_nullable
              as int,
      null == workoutIndex
          ? _value.workoutIndex
          : workoutIndex // ignore: cast_nullable_to_non_nullable
              as int,
      null == reps
          ? _value._reps
          : reps // ignore: cast_nullable_to_non_nullable
              as List<int>,
      null == setsLength
          ? _value.setsLength
          : setsLength // ignore: cast_nullable_to_non_nullable
              as int,
      null == exerciseList
          ? _value._exerciseList
          : exerciseList // ignore: cast_nullable_to_non_nullable
              as List<ExerciseModel>,
    ));
  }
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl(
      final List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
      this.weekNumber,
      this.dayNumber,
      this.circuitIndex,
      this.workoutIndex,
      final List<int> reps,
      this.setsLength,
      final List<ExerciseModel> exerciseList)
      : _subscriptionWorkoutCompleted = subscriptionWorkoutCompleted,
        _reps = reps,
        _exerciseList = exerciseList;

  final List<SubscriptionWorkoutCompleted> _subscriptionWorkoutCompleted;
  @override
  List<SubscriptionWorkoutCompleted> get subscriptionWorkoutCompleted {
    if (_subscriptionWorkoutCompleted is EqualUnmodifiableListView)
      return _subscriptionWorkoutCompleted;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subscriptionWorkoutCompleted);
  }

  @override
  final int weekNumber;
  @override
  final int dayNumber;
  @override
  final int circuitIndex;
  @override
  final int workoutIndex;
  final List<int> _reps;
  @override
  List<int> get reps {
    if (_reps is EqualUnmodifiableListView) return _reps;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reps);
  }

  @override
  final int setsLength;
  final List<ExerciseModel> _exerciseList;
  @override
  List<ExerciseModel> get exerciseList {
    if (_exerciseList is EqualUnmodifiableListView) return _exerciseList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_exerciseList);
  }

  @override
  String toString() {
    return 'LogWeightEvent.started(subscriptionWorkoutCompleted: $subscriptionWorkoutCompleted, weekNumber: $weekNumber, dayNumber: $dayNumber, circuitIndex: $circuitIndex, workoutIndex: $workoutIndex, reps: $reps, setsLength: $setsLength, exerciseList: $exerciseList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StartedImpl &&
            const DeepCollectionEquality().equals(
                other._subscriptionWorkoutCompleted,
                _subscriptionWorkoutCompleted) &&
            (identical(other.weekNumber, weekNumber) ||
                other.weekNumber == weekNumber) &&
            (identical(other.dayNumber, dayNumber) ||
                other.dayNumber == dayNumber) &&
            (identical(other.circuitIndex, circuitIndex) ||
                other.circuitIndex == circuitIndex) &&
            (identical(other.workoutIndex, workoutIndex) ||
                other.workoutIndex == workoutIndex) &&
            const DeepCollectionEquality().equals(other._reps, _reps) &&
            (identical(other.setsLength, setsLength) ||
                other.setsLength == setsLength) &&
            const DeepCollectionEquality()
                .equals(other._exerciseList, _exerciseList));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_subscriptionWorkoutCompleted),
      weekNumber,
      dayNumber,
      circuitIndex,
      workoutIndex,
      const DeepCollectionEquality().hash(_reps),
      setsLength,
      const DeepCollectionEquality().hash(_exerciseList));

  /// Create a copy of LogWeightEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StartedImplCopyWith<_$StartedImpl> get copyWith =>
      __$$StartedImplCopyWithImpl<_$StartedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            List<int> reps,
            int setsLength,
            List<ExerciseModel> exerciseList)
        started,
    required TResult Function(int index, int weight) updateWeight,
    required TResult Function() updateStates,
    required TResult Function(int weekNumber, int dayNumber, int circuitIndex,
            int workoutIndex, String subscriptionId)
        submitWeights,
  }) {
    return started(subscriptionWorkoutCompleted, weekNumber, dayNumber,
        circuitIndex, workoutIndex, reps, setsLength, exerciseList);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            List<int> reps,
            int setsLength,
            List<ExerciseModel> exerciseList)?
        started,
    TResult? Function(int index, int weight)? updateWeight,
    TResult? Function()? updateStates,
    TResult? Function(int weekNumber, int dayNumber, int circuitIndex,
            int workoutIndex, String subscriptionId)?
        submitWeights,
  }) {
    return started?.call(subscriptionWorkoutCompleted, weekNumber, dayNumber,
        circuitIndex, workoutIndex, reps, setsLength, exerciseList);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            List<int> reps,
            int setsLength,
            List<ExerciseModel> exerciseList)?
        started,
    TResult Function(int index, int weight)? updateWeight,
    TResult Function()? updateStates,
    TResult Function(int weekNumber, int dayNumber, int circuitIndex,
            int workoutIndex, String subscriptionId)?
        submitWeights,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(subscriptionWorkoutCompleted, weekNumber, dayNumber,
          circuitIndex, workoutIndex, reps, setsLength, exerciseList);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_UpdateWeight value) updateWeight,
    required TResult Function(_UpdateStates value) updateStates,
    required TResult Function(_SubmitWeights value) submitWeights,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateWeight value)? updateWeight,
    TResult? Function(_UpdateStates value)? updateStates,
    TResult? Function(_SubmitWeights value)? submitWeights,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateWeight value)? updateWeight,
    TResult Function(_UpdateStates value)? updateStates,
    TResult Function(_SubmitWeights value)? submitWeights,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements LogWeightEvent {
  const factory _Started(
      final List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
      final int weekNumber,
      final int dayNumber,
      final int circuitIndex,
      final int workoutIndex,
      final List<int> reps,
      final int setsLength,
      final List<ExerciseModel> exerciseList) = _$StartedImpl;

  List<SubscriptionWorkoutCompleted> get subscriptionWorkoutCompleted;
  int get weekNumber;
  int get dayNumber;
  int get circuitIndex;
  int get workoutIndex;
  List<int> get reps;
  int get setsLength;
  List<ExerciseModel> get exerciseList;

  /// Create a copy of LogWeightEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StartedImplCopyWith<_$StartedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateWeightImplCopyWith<$Res> {
  factory _$$UpdateWeightImplCopyWith(
          _$UpdateWeightImpl value, $Res Function(_$UpdateWeightImpl) then) =
      __$$UpdateWeightImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int index, int weight});
}

/// @nodoc
class __$$UpdateWeightImplCopyWithImpl<$Res>
    extends _$LogWeightEventCopyWithImpl<$Res, _$UpdateWeightImpl>
    implements _$$UpdateWeightImplCopyWith<$Res> {
  __$$UpdateWeightImplCopyWithImpl(
      _$UpdateWeightImpl _value, $Res Function(_$UpdateWeightImpl) _then)
      : super(_value, _then);

  /// Create a copy of LogWeightEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? index = null,
    Object? weight = null,
  }) {
    return _then(_$UpdateWeightImpl(
      null == index
          ? _value.index
          : index // ignore: cast_nullable_to_non_nullable
              as int,
      null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$UpdateWeightImpl implements _UpdateWeight {
  const _$UpdateWeightImpl(this.index, this.weight);

  @override
  final int index;
  @override
  final int weight;

  @override
  String toString() {
    return 'LogWeightEvent.updateWeight(index: $index, weight: $weight)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateWeightImpl &&
            (identical(other.index, index) || other.index == index) &&
            (identical(other.weight, weight) || other.weight == weight));
  }

  @override
  int get hashCode => Object.hash(runtimeType, index, weight);

  /// Create a copy of LogWeightEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateWeightImplCopyWith<_$UpdateWeightImpl> get copyWith =>
      __$$UpdateWeightImplCopyWithImpl<_$UpdateWeightImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            List<int> reps,
            int setsLength,
            List<ExerciseModel> exerciseList)
        started,
    required TResult Function(int index, int weight) updateWeight,
    required TResult Function() updateStates,
    required TResult Function(int weekNumber, int dayNumber, int circuitIndex,
            int workoutIndex, String subscriptionId)
        submitWeights,
  }) {
    return updateWeight(index, weight);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            List<int> reps,
            int setsLength,
            List<ExerciseModel> exerciseList)?
        started,
    TResult? Function(int index, int weight)? updateWeight,
    TResult? Function()? updateStates,
    TResult? Function(int weekNumber, int dayNumber, int circuitIndex,
            int workoutIndex, String subscriptionId)?
        submitWeights,
  }) {
    return updateWeight?.call(index, weight);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            List<int> reps,
            int setsLength,
            List<ExerciseModel> exerciseList)?
        started,
    TResult Function(int index, int weight)? updateWeight,
    TResult Function()? updateStates,
    TResult Function(int weekNumber, int dayNumber, int circuitIndex,
            int workoutIndex, String subscriptionId)?
        submitWeights,
    required TResult orElse(),
  }) {
    if (updateWeight != null) {
      return updateWeight(index, weight);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_UpdateWeight value) updateWeight,
    required TResult Function(_UpdateStates value) updateStates,
    required TResult Function(_SubmitWeights value) submitWeights,
  }) {
    return updateWeight(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateWeight value)? updateWeight,
    TResult? Function(_UpdateStates value)? updateStates,
    TResult? Function(_SubmitWeights value)? submitWeights,
  }) {
    return updateWeight?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateWeight value)? updateWeight,
    TResult Function(_UpdateStates value)? updateStates,
    TResult Function(_SubmitWeights value)? submitWeights,
    required TResult orElse(),
  }) {
    if (updateWeight != null) {
      return updateWeight(this);
    }
    return orElse();
  }
}

abstract class _UpdateWeight implements LogWeightEvent {
  const factory _UpdateWeight(final int index, final int weight) =
      _$UpdateWeightImpl;

  int get index;
  int get weight;

  /// Create a copy of LogWeightEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateWeightImplCopyWith<_$UpdateWeightImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateStatesImplCopyWith<$Res> {
  factory _$$UpdateStatesImplCopyWith(
          _$UpdateStatesImpl value, $Res Function(_$UpdateStatesImpl) then) =
      __$$UpdateStatesImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$UpdateStatesImplCopyWithImpl<$Res>
    extends _$LogWeightEventCopyWithImpl<$Res, _$UpdateStatesImpl>
    implements _$$UpdateStatesImplCopyWith<$Res> {
  __$$UpdateStatesImplCopyWithImpl(
      _$UpdateStatesImpl _value, $Res Function(_$UpdateStatesImpl) _then)
      : super(_value, _then);

  /// Create a copy of LogWeightEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$UpdateStatesImpl implements _UpdateStates {
  const _$UpdateStatesImpl();

  @override
  String toString() {
    return 'LogWeightEvent.updateStates()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$UpdateStatesImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            List<int> reps,
            int setsLength,
            List<ExerciseModel> exerciseList)
        started,
    required TResult Function(int index, int weight) updateWeight,
    required TResult Function() updateStates,
    required TResult Function(int weekNumber, int dayNumber, int circuitIndex,
            int workoutIndex, String subscriptionId)
        submitWeights,
  }) {
    return updateStates();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            List<int> reps,
            int setsLength,
            List<ExerciseModel> exerciseList)?
        started,
    TResult? Function(int index, int weight)? updateWeight,
    TResult? Function()? updateStates,
    TResult? Function(int weekNumber, int dayNumber, int circuitIndex,
            int workoutIndex, String subscriptionId)?
        submitWeights,
  }) {
    return updateStates?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            List<int> reps,
            int setsLength,
            List<ExerciseModel> exerciseList)?
        started,
    TResult Function(int index, int weight)? updateWeight,
    TResult Function()? updateStates,
    TResult Function(int weekNumber, int dayNumber, int circuitIndex,
            int workoutIndex, String subscriptionId)?
        submitWeights,
    required TResult orElse(),
  }) {
    if (updateStates != null) {
      return updateStates();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_UpdateWeight value) updateWeight,
    required TResult Function(_UpdateStates value) updateStates,
    required TResult Function(_SubmitWeights value) submitWeights,
  }) {
    return updateStates(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateWeight value)? updateWeight,
    TResult? Function(_UpdateStates value)? updateStates,
    TResult? Function(_SubmitWeights value)? submitWeights,
  }) {
    return updateStates?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateWeight value)? updateWeight,
    TResult Function(_UpdateStates value)? updateStates,
    TResult Function(_SubmitWeights value)? submitWeights,
    required TResult orElse(),
  }) {
    if (updateStates != null) {
      return updateStates(this);
    }
    return orElse();
  }
}

abstract class _UpdateStates implements LogWeightEvent {
  const factory _UpdateStates() = _$UpdateStatesImpl;
}

/// @nodoc
abstract class _$$SubmitWeightsImplCopyWith<$Res> {
  factory _$$SubmitWeightsImplCopyWith(
          _$SubmitWeightsImpl value, $Res Function(_$SubmitWeightsImpl) then) =
      __$$SubmitWeightsImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {int weekNumber,
      int dayNumber,
      int circuitIndex,
      int workoutIndex,
      String subscriptionId});
}

/// @nodoc
class __$$SubmitWeightsImplCopyWithImpl<$Res>
    extends _$LogWeightEventCopyWithImpl<$Res, _$SubmitWeightsImpl>
    implements _$$SubmitWeightsImplCopyWith<$Res> {
  __$$SubmitWeightsImplCopyWithImpl(
      _$SubmitWeightsImpl _value, $Res Function(_$SubmitWeightsImpl) _then)
      : super(_value, _then);

  /// Create a copy of LogWeightEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekNumber = null,
    Object? dayNumber = null,
    Object? circuitIndex = null,
    Object? workoutIndex = null,
    Object? subscriptionId = null,
  }) {
    return _then(_$SubmitWeightsImpl(
      null == weekNumber
          ? _value.weekNumber
          : weekNumber // ignore: cast_nullable_to_non_nullable
              as int,
      null == dayNumber
          ? _value.dayNumber
          : dayNumber // ignore: cast_nullable_to_non_nullable
              as int,
      null == circuitIndex
          ? _value.circuitIndex
          : circuitIndex // ignore: cast_nullable_to_non_nullable
              as int,
      null == workoutIndex
          ? _value.workoutIndex
          : workoutIndex // ignore: cast_nullable_to_non_nullable
              as int,
      null == subscriptionId
          ? _value.subscriptionId
          : subscriptionId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SubmitWeightsImpl implements _SubmitWeights {
  const _$SubmitWeightsImpl(this.weekNumber, this.dayNumber, this.circuitIndex,
      this.workoutIndex, this.subscriptionId);

  @override
  final int weekNumber;
  @override
  final int dayNumber;
  @override
  final int circuitIndex;
  @override
  final int workoutIndex;
  @override
  final String subscriptionId;

  @override
  String toString() {
    return 'LogWeightEvent.submitWeights(weekNumber: $weekNumber, dayNumber: $dayNumber, circuitIndex: $circuitIndex, workoutIndex: $workoutIndex, subscriptionId: $subscriptionId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubmitWeightsImpl &&
            (identical(other.weekNumber, weekNumber) ||
                other.weekNumber == weekNumber) &&
            (identical(other.dayNumber, dayNumber) ||
                other.dayNumber == dayNumber) &&
            (identical(other.circuitIndex, circuitIndex) ||
                other.circuitIndex == circuitIndex) &&
            (identical(other.workoutIndex, workoutIndex) ||
                other.workoutIndex == workoutIndex) &&
            (identical(other.subscriptionId, subscriptionId) ||
                other.subscriptionId == subscriptionId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, weekNumber, dayNumber,
      circuitIndex, workoutIndex, subscriptionId);

  /// Create a copy of LogWeightEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubmitWeightsImplCopyWith<_$SubmitWeightsImpl> get copyWith =>
      __$$SubmitWeightsImplCopyWithImpl<_$SubmitWeightsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            List<int> reps,
            int setsLength,
            List<ExerciseModel> exerciseList)
        started,
    required TResult Function(int index, int weight) updateWeight,
    required TResult Function() updateStates,
    required TResult Function(int weekNumber, int dayNumber, int circuitIndex,
            int workoutIndex, String subscriptionId)
        submitWeights,
  }) {
    return submitWeights(
        weekNumber, dayNumber, circuitIndex, workoutIndex, subscriptionId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            List<int> reps,
            int setsLength,
            List<ExerciseModel> exerciseList)?
        started,
    TResult? Function(int index, int weight)? updateWeight,
    TResult? Function()? updateStates,
    TResult? Function(int weekNumber, int dayNumber, int circuitIndex,
            int workoutIndex, String subscriptionId)?
        submitWeights,
  }) {
    return submitWeights?.call(
        weekNumber, dayNumber, circuitIndex, workoutIndex, subscriptionId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            List<int> reps,
            int setsLength,
            List<ExerciseModel> exerciseList)?
        started,
    TResult Function(int index, int weight)? updateWeight,
    TResult Function()? updateStates,
    TResult Function(int weekNumber, int dayNumber, int circuitIndex,
            int workoutIndex, String subscriptionId)?
        submitWeights,
    required TResult orElse(),
  }) {
    if (submitWeights != null) {
      return submitWeights(
          weekNumber, dayNumber, circuitIndex, workoutIndex, subscriptionId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_UpdateWeight value) updateWeight,
    required TResult Function(_UpdateStates value) updateStates,
    required TResult Function(_SubmitWeights value) submitWeights,
  }) {
    return submitWeights(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateWeight value)? updateWeight,
    TResult? Function(_UpdateStates value)? updateStates,
    TResult? Function(_SubmitWeights value)? submitWeights,
  }) {
    return submitWeights?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateWeight value)? updateWeight,
    TResult Function(_UpdateStates value)? updateStates,
    TResult Function(_SubmitWeights value)? submitWeights,
    required TResult orElse(),
  }) {
    if (submitWeights != null) {
      return submitWeights(this);
    }
    return orElse();
  }
}

abstract class _SubmitWeights implements LogWeightEvent {
  const factory _SubmitWeights(
      final int weekNumber,
      final int dayNumber,
      final int circuitIndex,
      final int workoutIndex,
      final String subscriptionId) = _$SubmitWeightsImpl;

  int get weekNumber;
  int get dayNumber;
  int get circuitIndex;
  int get workoutIndex;
  String get subscriptionId;

  /// Create a copy of LogWeightEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubmitWeightsImplCopyWith<_$SubmitWeightsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$LogWeightState {
  List<int> get weights => throw _privateConstructorUsedError;
  List<WrokoutSetState> get states => throw _privateConstructorUsedError;
  List<List<WrokoutSetState>> get circuitStates =>
      throw _privateConstructorUsedError;
  List<Map<String, dynamic>> get sets => throw _privateConstructorUsedError;
  bool get isButtonActive => throw _privateConstructorUsedError;
  bool get isSubmitted => throw _privateConstructorUsedError;
  RequestState get requestState => throw _privateConstructorUsedError;
  String? get errorMsg => throw _privateConstructorUsedError;
  ProgressResponseModel? get progressResponse =>
      throw _privateConstructorUsedError;

  /// Create a copy of LogWeightState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LogWeightStateCopyWith<LogWeightState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LogWeightStateCopyWith<$Res> {
  factory $LogWeightStateCopyWith(
          LogWeightState value, $Res Function(LogWeightState) then) =
      _$LogWeightStateCopyWithImpl<$Res, LogWeightState>;
  @useResult
  $Res call(
      {List<int> weights,
      List<WrokoutSetState> states,
      List<List<WrokoutSetState>> circuitStates,
      List<Map<String, dynamic>> sets,
      bool isButtonActive,
      bool isSubmitted,
      RequestState requestState,
      String? errorMsg,
      ProgressResponseModel? progressResponse});

  $ProgressResponseModelCopyWith<$Res>? get progressResponse;
}

/// @nodoc
class _$LogWeightStateCopyWithImpl<$Res, $Val extends LogWeightState>
    implements $LogWeightStateCopyWith<$Res> {
  _$LogWeightStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LogWeightState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weights = null,
    Object? states = null,
    Object? circuitStates = null,
    Object? sets = null,
    Object? isButtonActive = null,
    Object? isSubmitted = null,
    Object? requestState = null,
    Object? errorMsg = freezed,
    Object? progressResponse = freezed,
  }) {
    return _then(_value.copyWith(
      weights: null == weights
          ? _value.weights
          : weights // ignore: cast_nullable_to_non_nullable
              as List<int>,
      states: null == states
          ? _value.states
          : states // ignore: cast_nullable_to_non_nullable
              as List<WrokoutSetState>,
      circuitStates: null == circuitStates
          ? _value.circuitStates
          : circuitStates // ignore: cast_nullable_to_non_nullable
              as List<List<WrokoutSetState>>,
      sets: null == sets
          ? _value.sets
          : sets // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      isButtonActive: null == isButtonActive
          ? _value.isButtonActive
          : isButtonActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isSubmitted: null == isSubmitted
          ? _value.isSubmitted
          : isSubmitted // ignore: cast_nullable_to_non_nullable
              as bool,
      requestState: null == requestState
          ? _value.requestState
          : requestState // ignore: cast_nullable_to_non_nullable
              as RequestState,
      errorMsg: freezed == errorMsg
          ? _value.errorMsg
          : errorMsg // ignore: cast_nullable_to_non_nullable
              as String?,
      progressResponse: freezed == progressResponse
          ? _value.progressResponse
          : progressResponse // ignore: cast_nullable_to_non_nullable
              as ProgressResponseModel?,
    ) as $Val);
  }

  /// Create a copy of LogWeightState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProgressResponseModelCopyWith<$Res>? get progressResponse {
    if (_value.progressResponse == null) {
      return null;
    }

    return $ProgressResponseModelCopyWith<$Res>(_value.progressResponse!,
        (value) {
      return _then(_value.copyWith(progressResponse: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LogWeightStateImplCopyWith<$Res>
    implements $LogWeightStateCopyWith<$Res> {
  factory _$$LogWeightStateImplCopyWith(_$LogWeightStateImpl value,
          $Res Function(_$LogWeightStateImpl) then) =
      __$$LogWeightStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<int> weights,
      List<WrokoutSetState> states,
      List<List<WrokoutSetState>> circuitStates,
      List<Map<String, dynamic>> sets,
      bool isButtonActive,
      bool isSubmitted,
      RequestState requestState,
      String? errorMsg,
      ProgressResponseModel? progressResponse});

  @override
  $ProgressResponseModelCopyWith<$Res>? get progressResponse;
}

/// @nodoc
class __$$LogWeightStateImplCopyWithImpl<$Res>
    extends _$LogWeightStateCopyWithImpl<$Res, _$LogWeightStateImpl>
    implements _$$LogWeightStateImplCopyWith<$Res> {
  __$$LogWeightStateImplCopyWithImpl(
      _$LogWeightStateImpl _value, $Res Function(_$LogWeightStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of LogWeightState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weights = null,
    Object? states = null,
    Object? circuitStates = null,
    Object? sets = null,
    Object? isButtonActive = null,
    Object? isSubmitted = null,
    Object? requestState = null,
    Object? errorMsg = freezed,
    Object? progressResponse = freezed,
  }) {
    return _then(_$LogWeightStateImpl(
      weights: null == weights
          ? _value._weights
          : weights // ignore: cast_nullable_to_non_nullable
              as List<int>,
      states: null == states
          ? _value._states
          : states // ignore: cast_nullable_to_non_nullable
              as List<WrokoutSetState>,
      circuitStates: null == circuitStates
          ? _value._circuitStates
          : circuitStates // ignore: cast_nullable_to_non_nullable
              as List<List<WrokoutSetState>>,
      sets: null == sets
          ? _value._sets
          : sets // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      isButtonActive: null == isButtonActive
          ? _value.isButtonActive
          : isButtonActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isSubmitted: null == isSubmitted
          ? _value.isSubmitted
          : isSubmitted // ignore: cast_nullable_to_non_nullable
              as bool,
      requestState: null == requestState
          ? _value.requestState
          : requestState // ignore: cast_nullable_to_non_nullable
              as RequestState,
      errorMsg: freezed == errorMsg
          ? _value.errorMsg
          : errorMsg // ignore: cast_nullable_to_non_nullable
              as String?,
      progressResponse: freezed == progressResponse
          ? _value.progressResponse
          : progressResponse // ignore: cast_nullable_to_non_nullable
              as ProgressResponseModel?,
    ));
  }
}

/// @nodoc

class _$LogWeightStateImpl implements _LogWeightState {
  const _$LogWeightStateImpl(
      {final List<int> weights = const [],
      final List<WrokoutSetState> states = const [],
      final List<List<WrokoutSetState>> circuitStates = const [],
      final List<Map<String, dynamic>> sets = const [],
      this.isButtonActive = false,
      this.isSubmitted = false,
      this.requestState = RequestState.init,
      this.errorMsg,
      this.progressResponse})
      : _weights = weights,
        _states = states,
        _circuitStates = circuitStates,
        _sets = sets;

  final List<int> _weights;
  @override
  @JsonKey()
  List<int> get weights {
    if (_weights is EqualUnmodifiableListView) return _weights;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_weights);
  }

  final List<WrokoutSetState> _states;
  @override
  @JsonKey()
  List<WrokoutSetState> get states {
    if (_states is EqualUnmodifiableListView) return _states;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_states);
  }

  final List<List<WrokoutSetState>> _circuitStates;
  @override
  @JsonKey()
  List<List<WrokoutSetState>> get circuitStates {
    if (_circuitStates is EqualUnmodifiableListView) return _circuitStates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_circuitStates);
  }

  final List<Map<String, dynamic>> _sets;
  @override
  @JsonKey()
  List<Map<String, dynamic>> get sets {
    if (_sets is EqualUnmodifiableListView) return _sets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sets);
  }

  @override
  @JsonKey()
  final bool isButtonActive;
  @override
  @JsonKey()
  final bool isSubmitted;
  @override
  @JsonKey()
  final RequestState requestState;
  @override
  final String? errorMsg;
  @override
  final ProgressResponseModel? progressResponse;

  @override
  String toString() {
    return 'LogWeightState(weights: $weights, states: $states, circuitStates: $circuitStates, sets: $sets, isButtonActive: $isButtonActive, isSubmitted: $isSubmitted, requestState: $requestState, errorMsg: $errorMsg, progressResponse: $progressResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LogWeightStateImpl &&
            const DeepCollectionEquality().equals(other._weights, _weights) &&
            const DeepCollectionEquality().equals(other._states, _states) &&
            const DeepCollectionEquality()
                .equals(other._circuitStates, _circuitStates) &&
            const DeepCollectionEquality().equals(other._sets, _sets) &&
            (identical(other.isButtonActive, isButtonActive) ||
                other.isButtonActive == isButtonActive) &&
            (identical(other.isSubmitted, isSubmitted) ||
                other.isSubmitted == isSubmitted) &&
            (identical(other.requestState, requestState) ||
                other.requestState == requestState) &&
            (identical(other.errorMsg, errorMsg) ||
                other.errorMsg == errorMsg) &&
            (identical(other.progressResponse, progressResponse) ||
                other.progressResponse == progressResponse));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_weights),
      const DeepCollectionEquality().hash(_states),
      const DeepCollectionEquality().hash(_circuitStates),
      const DeepCollectionEquality().hash(_sets),
      isButtonActive,
      isSubmitted,
      requestState,
      errorMsg,
      progressResponse);

  /// Create a copy of LogWeightState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LogWeightStateImplCopyWith<_$LogWeightStateImpl> get copyWith =>
      __$$LogWeightStateImplCopyWithImpl<_$LogWeightStateImpl>(
          this, _$identity);
}

abstract class _LogWeightState implements LogWeightState {
  const factory _LogWeightState(
      {final List<int> weights,
      final List<WrokoutSetState> states,
      final List<List<WrokoutSetState>> circuitStates,
      final List<Map<String, dynamic>> sets,
      final bool isButtonActive,
      final bool isSubmitted,
      final RequestState requestState,
      final String? errorMsg,
      final ProgressResponseModel? progressResponse}) = _$LogWeightStateImpl;

  @override
  List<int> get weights;
  @override
  List<WrokoutSetState> get states;
  @override
  List<List<WrokoutSetState>> get circuitStates;
  @override
  List<Map<String, dynamic>> get sets;
  @override
  bool get isButtonActive;
  @override
  bool get isSubmitted;
  @override
  RequestState get requestState;
  @override
  String? get errorMsg;
  @override
  ProgressResponseModel? get progressResponse;

  /// Create a copy of LogWeightState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LogWeightStateImplCopyWith<_$LogWeightStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
