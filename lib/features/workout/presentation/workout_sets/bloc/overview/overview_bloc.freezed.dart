// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'overview_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$OverviewEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int currentStoryCuirctIndex,
            int currentStoryExerciseIndex,
            int currentStorySetIndex,
            int totalCircuits,
            List<int> exercisesPerCircuit,
            Map<String, int> setsLengths,
            int weekNumber,
            int dayNumber)
        calculateStates,
    required TResult Function(
            int circuitIndex, int exerciseIndex, int index, int weight)
        updateStateByIndex,
    required TResult Function(
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            String subscriptionId,
            int reps,
            int weight,
            int setNumber)
        submitWeights,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int currentStoryCuirctIndex,
            int currentStoryExerciseIndex,
            int currentStorySetIndex,
            int totalCircuits,
            List<int> exercisesPerCircuit,
            Map<String, int> setsLengths,
            int weekNumber,
            int dayNumber)?
        calculateStates,
    TResult? Function(
            int circuitIndex, int exerciseIndex, int index, int weight)?
        updateStateByIndex,
    TResult? Function(
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            String subscriptionId,
            int reps,
            int weight,
            int setNumber)?
        submitWeights,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int currentStoryCuirctIndex,
            int currentStoryExerciseIndex,
            int currentStorySetIndex,
            int totalCircuits,
            List<int> exercisesPerCircuit,
            Map<String, int> setsLengths,
            int weekNumber,
            int dayNumber)?
        calculateStates,
    TResult Function(
            int circuitIndex, int exerciseIndex, int index, int weight)?
        updateStateByIndex,
    TResult Function(
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            String subscriptionId,
            int reps,
            int weight,
            int setNumber)?
        submitWeights,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_CalculateStates value) calculateStates,
    required TResult Function(_UpdateStateByIndex value) updateStateByIndex,
    required TResult Function(_SubmitWeights value) submitWeights,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_CalculateStates value)? calculateStates,
    TResult? Function(_UpdateStateByIndex value)? updateStateByIndex,
    TResult? Function(_SubmitWeights value)? submitWeights,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_CalculateStates value)? calculateStates,
    TResult Function(_UpdateStateByIndex value)? updateStateByIndex,
    TResult Function(_SubmitWeights value)? submitWeights,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OverviewEventCopyWith<$Res> {
  factory $OverviewEventCopyWith(
          OverviewEvent value, $Res Function(OverviewEvent) then) =
      _$OverviewEventCopyWithImpl<$Res, OverviewEvent>;
}

/// @nodoc
class _$OverviewEventCopyWithImpl<$Res, $Val extends OverviewEvent>
    implements $OverviewEventCopyWith<$Res> {
  _$OverviewEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OverviewEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
          _$StartedImpl value, $Res Function(_$StartedImpl) then) =
      __$$StartedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$OverviewEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
      _$StartedImpl _value, $Res Function(_$StartedImpl) _then)
      : super(_value, _then);

  /// Create a copy of OverviewEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'OverviewEvent.started()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StartedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int currentStoryCuirctIndex,
            int currentStoryExerciseIndex,
            int currentStorySetIndex,
            int totalCircuits,
            List<int> exercisesPerCircuit,
            Map<String, int> setsLengths,
            int weekNumber,
            int dayNumber)
        calculateStates,
    required TResult Function(
            int circuitIndex, int exerciseIndex, int index, int weight)
        updateStateByIndex,
    required TResult Function(
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            String subscriptionId,
            int reps,
            int weight,
            int setNumber)
        submitWeights,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int currentStoryCuirctIndex,
            int currentStoryExerciseIndex,
            int currentStorySetIndex,
            int totalCircuits,
            List<int> exercisesPerCircuit,
            Map<String, int> setsLengths,
            int weekNumber,
            int dayNumber)?
        calculateStates,
    TResult? Function(
            int circuitIndex, int exerciseIndex, int index, int weight)?
        updateStateByIndex,
    TResult? Function(
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            String subscriptionId,
            int reps,
            int weight,
            int setNumber)?
        submitWeights,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int currentStoryCuirctIndex,
            int currentStoryExerciseIndex,
            int currentStorySetIndex,
            int totalCircuits,
            List<int> exercisesPerCircuit,
            Map<String, int> setsLengths,
            int weekNumber,
            int dayNumber)?
        calculateStates,
    TResult Function(
            int circuitIndex, int exerciseIndex, int index, int weight)?
        updateStateByIndex,
    TResult Function(
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            String subscriptionId,
            int reps,
            int weight,
            int setNumber)?
        submitWeights,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_CalculateStates value) calculateStates,
    required TResult Function(_UpdateStateByIndex value) updateStateByIndex,
    required TResult Function(_SubmitWeights value) submitWeights,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_CalculateStates value)? calculateStates,
    TResult? Function(_UpdateStateByIndex value)? updateStateByIndex,
    TResult? Function(_SubmitWeights value)? submitWeights,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_CalculateStates value)? calculateStates,
    TResult Function(_UpdateStateByIndex value)? updateStateByIndex,
    TResult Function(_SubmitWeights value)? submitWeights,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements OverviewEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
abstract class _$$CalculateStatesImplCopyWith<$Res> {
  factory _$$CalculateStatesImplCopyWith(_$CalculateStatesImpl value,
          $Res Function(_$CalculateStatesImpl) then) =
      __$$CalculateStatesImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
      int currentStoryCuirctIndex,
      int currentStoryExerciseIndex,
      int currentStorySetIndex,
      int totalCircuits,
      List<int> exercisesPerCircuit,
      Map<String, int> setsLengths,
      int weekNumber,
      int dayNumber});
}

/// @nodoc
class __$$CalculateStatesImplCopyWithImpl<$Res>
    extends _$OverviewEventCopyWithImpl<$Res, _$CalculateStatesImpl>
    implements _$$CalculateStatesImplCopyWith<$Res> {
  __$$CalculateStatesImplCopyWithImpl(
      _$CalculateStatesImpl _value, $Res Function(_$CalculateStatesImpl) _then)
      : super(_value, _then);

  /// Create a copy of OverviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subscriptionWorkoutCompleted = null,
    Object? currentStoryCuirctIndex = null,
    Object? currentStoryExerciseIndex = null,
    Object? currentStorySetIndex = null,
    Object? totalCircuits = null,
    Object? exercisesPerCircuit = null,
    Object? setsLengths = null,
    Object? weekNumber = null,
    Object? dayNumber = null,
  }) {
    return _then(_$CalculateStatesImpl(
      subscriptionWorkoutCompleted: null == subscriptionWorkoutCompleted
          ? _value._subscriptionWorkoutCompleted
          : subscriptionWorkoutCompleted // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionWorkoutCompleted>,
      currentStoryCuirctIndex: null == currentStoryCuirctIndex
          ? _value.currentStoryCuirctIndex
          : currentStoryCuirctIndex // ignore: cast_nullable_to_non_nullable
              as int,
      currentStoryExerciseIndex: null == currentStoryExerciseIndex
          ? _value.currentStoryExerciseIndex
          : currentStoryExerciseIndex // ignore: cast_nullable_to_non_nullable
              as int,
      currentStorySetIndex: null == currentStorySetIndex
          ? _value.currentStorySetIndex
          : currentStorySetIndex // ignore: cast_nullable_to_non_nullable
              as int,
      totalCircuits: null == totalCircuits
          ? _value.totalCircuits
          : totalCircuits // ignore: cast_nullable_to_non_nullable
              as int,
      exercisesPerCircuit: null == exercisesPerCircuit
          ? _value._exercisesPerCircuit
          : exercisesPerCircuit // ignore: cast_nullable_to_non_nullable
              as List<int>,
      setsLengths: null == setsLengths
          ? _value._setsLengths
          : setsLengths // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
      weekNumber: null == weekNumber
          ? _value.weekNumber
          : weekNumber // ignore: cast_nullable_to_non_nullable
              as int,
      dayNumber: null == dayNumber
          ? _value.dayNumber
          : dayNumber // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$CalculateStatesImpl implements _CalculateStates {
  const _$CalculateStatesImpl(
      {required final List<SubscriptionWorkoutCompleted>
          subscriptionWorkoutCompleted,
      required this.currentStoryCuirctIndex,
      required this.currentStoryExerciseIndex,
      required this.currentStorySetIndex,
      required this.totalCircuits,
      required final List<int> exercisesPerCircuit,
      required final Map<String, int> setsLengths,
      required this.weekNumber,
      required this.dayNumber})
      : _subscriptionWorkoutCompleted = subscriptionWorkoutCompleted,
        _exercisesPerCircuit = exercisesPerCircuit,
        _setsLengths = setsLengths;

  final List<SubscriptionWorkoutCompleted> _subscriptionWorkoutCompleted;
  @override
  List<SubscriptionWorkoutCompleted> get subscriptionWorkoutCompleted {
    if (_subscriptionWorkoutCompleted is EqualUnmodifiableListView)
      return _subscriptionWorkoutCompleted;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subscriptionWorkoutCompleted);
  }

  @override
  final int currentStoryCuirctIndex;
  @override
  final int currentStoryExerciseIndex;
  @override
  final int currentStorySetIndex;
  @override
  final int totalCircuits;
  final List<int> _exercisesPerCircuit;
  @override
  List<int> get exercisesPerCircuit {
    if (_exercisesPerCircuit is EqualUnmodifiableListView)
      return _exercisesPerCircuit;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_exercisesPerCircuit);
  }

  final Map<String, int> _setsLengths;
  @override
  Map<String, int> get setsLengths {
    if (_setsLengths is EqualUnmodifiableMapView) return _setsLengths;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_setsLengths);
  }

  @override
  final int weekNumber;
  @override
  final int dayNumber;

  @override
  String toString() {
    return 'OverviewEvent.calculateStates(subscriptionWorkoutCompleted: $subscriptionWorkoutCompleted, currentStoryCuirctIndex: $currentStoryCuirctIndex, currentStoryExerciseIndex: $currentStoryExerciseIndex, currentStorySetIndex: $currentStorySetIndex, totalCircuits: $totalCircuits, exercisesPerCircuit: $exercisesPerCircuit, setsLengths: $setsLengths, weekNumber: $weekNumber, dayNumber: $dayNumber)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CalculateStatesImpl &&
            const DeepCollectionEquality().equals(
                other._subscriptionWorkoutCompleted,
                _subscriptionWorkoutCompleted) &&
            (identical(
                    other.currentStoryCuirctIndex, currentStoryCuirctIndex) ||
                other.currentStoryCuirctIndex == currentStoryCuirctIndex) &&
            (identical(other.currentStoryExerciseIndex,
                    currentStoryExerciseIndex) ||
                other.currentStoryExerciseIndex == currentStoryExerciseIndex) &&
            (identical(other.currentStorySetIndex, currentStorySetIndex) ||
                other.currentStorySetIndex == currentStorySetIndex) &&
            (identical(other.totalCircuits, totalCircuits) ||
                other.totalCircuits == totalCircuits) &&
            const DeepCollectionEquality()
                .equals(other._exercisesPerCircuit, _exercisesPerCircuit) &&
            const DeepCollectionEquality()
                .equals(other._setsLengths, _setsLengths) &&
            (identical(other.weekNumber, weekNumber) ||
                other.weekNumber == weekNumber) &&
            (identical(other.dayNumber, dayNumber) ||
                other.dayNumber == dayNumber));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_subscriptionWorkoutCompleted),
      currentStoryCuirctIndex,
      currentStoryExerciseIndex,
      currentStorySetIndex,
      totalCircuits,
      const DeepCollectionEquality().hash(_exercisesPerCircuit),
      const DeepCollectionEquality().hash(_setsLengths),
      weekNumber,
      dayNumber);

  /// Create a copy of OverviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CalculateStatesImplCopyWith<_$CalculateStatesImpl> get copyWith =>
      __$$CalculateStatesImplCopyWithImpl<_$CalculateStatesImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int currentStoryCuirctIndex,
            int currentStoryExerciseIndex,
            int currentStorySetIndex,
            int totalCircuits,
            List<int> exercisesPerCircuit,
            Map<String, int> setsLengths,
            int weekNumber,
            int dayNumber)
        calculateStates,
    required TResult Function(
            int circuitIndex, int exerciseIndex, int index, int weight)
        updateStateByIndex,
    required TResult Function(
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            String subscriptionId,
            int reps,
            int weight,
            int setNumber)
        submitWeights,
  }) {
    return calculateStates(
        subscriptionWorkoutCompleted,
        currentStoryCuirctIndex,
        currentStoryExerciseIndex,
        currentStorySetIndex,
        totalCircuits,
        exercisesPerCircuit,
        setsLengths,
        weekNumber,
        dayNumber);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int currentStoryCuirctIndex,
            int currentStoryExerciseIndex,
            int currentStorySetIndex,
            int totalCircuits,
            List<int> exercisesPerCircuit,
            Map<String, int> setsLengths,
            int weekNumber,
            int dayNumber)?
        calculateStates,
    TResult? Function(
            int circuitIndex, int exerciseIndex, int index, int weight)?
        updateStateByIndex,
    TResult? Function(
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            String subscriptionId,
            int reps,
            int weight,
            int setNumber)?
        submitWeights,
  }) {
    return calculateStates?.call(
        subscriptionWorkoutCompleted,
        currentStoryCuirctIndex,
        currentStoryExerciseIndex,
        currentStorySetIndex,
        totalCircuits,
        exercisesPerCircuit,
        setsLengths,
        weekNumber,
        dayNumber);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int currentStoryCuirctIndex,
            int currentStoryExerciseIndex,
            int currentStorySetIndex,
            int totalCircuits,
            List<int> exercisesPerCircuit,
            Map<String, int> setsLengths,
            int weekNumber,
            int dayNumber)?
        calculateStates,
    TResult Function(
            int circuitIndex, int exerciseIndex, int index, int weight)?
        updateStateByIndex,
    TResult Function(
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            String subscriptionId,
            int reps,
            int weight,
            int setNumber)?
        submitWeights,
    required TResult orElse(),
  }) {
    if (calculateStates != null) {
      return calculateStates(
          subscriptionWorkoutCompleted,
          currentStoryCuirctIndex,
          currentStoryExerciseIndex,
          currentStorySetIndex,
          totalCircuits,
          exercisesPerCircuit,
          setsLengths,
          weekNumber,
          dayNumber);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_CalculateStates value) calculateStates,
    required TResult Function(_UpdateStateByIndex value) updateStateByIndex,
    required TResult Function(_SubmitWeights value) submitWeights,
  }) {
    return calculateStates(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_CalculateStates value)? calculateStates,
    TResult? Function(_UpdateStateByIndex value)? updateStateByIndex,
    TResult? Function(_SubmitWeights value)? submitWeights,
  }) {
    return calculateStates?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_CalculateStates value)? calculateStates,
    TResult Function(_UpdateStateByIndex value)? updateStateByIndex,
    TResult Function(_SubmitWeights value)? submitWeights,
    required TResult orElse(),
  }) {
    if (calculateStates != null) {
      return calculateStates(this);
    }
    return orElse();
  }
}

abstract class _CalculateStates implements OverviewEvent {
  const factory _CalculateStates(
      {required final List<SubscriptionWorkoutCompleted>
          subscriptionWorkoutCompleted,
      required final int currentStoryCuirctIndex,
      required final int currentStoryExerciseIndex,
      required final int currentStorySetIndex,
      required final int totalCircuits,
      required final List<int> exercisesPerCircuit,
      required final Map<String, int> setsLengths,
      required final int weekNumber,
      required final int dayNumber}) = _$CalculateStatesImpl;

  List<SubscriptionWorkoutCompleted> get subscriptionWorkoutCompleted;
  int get currentStoryCuirctIndex;
  int get currentStoryExerciseIndex;
  int get currentStorySetIndex;
  int get totalCircuits;
  List<int> get exercisesPerCircuit;
  Map<String, int> get setsLengths;
  int get weekNumber;
  int get dayNumber;

  /// Create a copy of OverviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CalculateStatesImplCopyWith<_$CalculateStatesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateStateByIndexImplCopyWith<$Res> {
  factory _$$UpdateStateByIndexImplCopyWith(_$UpdateStateByIndexImpl value,
          $Res Function(_$UpdateStateByIndexImpl) then) =
      __$$UpdateStateByIndexImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int circuitIndex, int exerciseIndex, int index, int weight});
}

/// @nodoc
class __$$UpdateStateByIndexImplCopyWithImpl<$Res>
    extends _$OverviewEventCopyWithImpl<$Res, _$UpdateStateByIndexImpl>
    implements _$$UpdateStateByIndexImplCopyWith<$Res> {
  __$$UpdateStateByIndexImplCopyWithImpl(_$UpdateStateByIndexImpl _value,
      $Res Function(_$UpdateStateByIndexImpl) _then)
      : super(_value, _then);

  /// Create a copy of OverviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? circuitIndex = null,
    Object? exerciseIndex = null,
    Object? index = null,
    Object? weight = null,
  }) {
    return _then(_$UpdateStateByIndexImpl(
      circuitIndex: null == circuitIndex
          ? _value.circuitIndex
          : circuitIndex // ignore: cast_nullable_to_non_nullable
              as int,
      exerciseIndex: null == exerciseIndex
          ? _value.exerciseIndex
          : exerciseIndex // ignore: cast_nullable_to_non_nullable
              as int,
      index: null == index
          ? _value.index
          : index // ignore: cast_nullable_to_non_nullable
              as int,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$UpdateStateByIndexImpl implements _UpdateStateByIndex {
  const _$UpdateStateByIndexImpl(
      {required this.circuitIndex,
      required this.exerciseIndex,
      required this.index,
      required this.weight});

  @override
  final int circuitIndex;
  @override
  final int exerciseIndex;
  @override
  final int index;
  @override
  final int weight;

  @override
  String toString() {
    return 'OverviewEvent.updateStateByIndex(circuitIndex: $circuitIndex, exerciseIndex: $exerciseIndex, index: $index, weight: $weight)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateStateByIndexImpl &&
            (identical(other.circuitIndex, circuitIndex) ||
                other.circuitIndex == circuitIndex) &&
            (identical(other.exerciseIndex, exerciseIndex) ||
                other.exerciseIndex == exerciseIndex) &&
            (identical(other.index, index) || other.index == index) &&
            (identical(other.weight, weight) || other.weight == weight));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, circuitIndex, exerciseIndex, index, weight);

  /// Create a copy of OverviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateStateByIndexImplCopyWith<_$UpdateStateByIndexImpl> get copyWith =>
      __$$UpdateStateByIndexImplCopyWithImpl<_$UpdateStateByIndexImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int currentStoryCuirctIndex,
            int currentStoryExerciseIndex,
            int currentStorySetIndex,
            int totalCircuits,
            List<int> exercisesPerCircuit,
            Map<String, int> setsLengths,
            int weekNumber,
            int dayNumber)
        calculateStates,
    required TResult Function(
            int circuitIndex, int exerciseIndex, int index, int weight)
        updateStateByIndex,
    required TResult Function(
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            String subscriptionId,
            int reps,
            int weight,
            int setNumber)
        submitWeights,
  }) {
    return updateStateByIndex(circuitIndex, exerciseIndex, index, weight);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int currentStoryCuirctIndex,
            int currentStoryExerciseIndex,
            int currentStorySetIndex,
            int totalCircuits,
            List<int> exercisesPerCircuit,
            Map<String, int> setsLengths,
            int weekNumber,
            int dayNumber)?
        calculateStates,
    TResult? Function(
            int circuitIndex, int exerciseIndex, int index, int weight)?
        updateStateByIndex,
    TResult? Function(
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            String subscriptionId,
            int reps,
            int weight,
            int setNumber)?
        submitWeights,
  }) {
    return updateStateByIndex?.call(circuitIndex, exerciseIndex, index, weight);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int currentStoryCuirctIndex,
            int currentStoryExerciseIndex,
            int currentStorySetIndex,
            int totalCircuits,
            List<int> exercisesPerCircuit,
            Map<String, int> setsLengths,
            int weekNumber,
            int dayNumber)?
        calculateStates,
    TResult Function(
            int circuitIndex, int exerciseIndex, int index, int weight)?
        updateStateByIndex,
    TResult Function(
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            String subscriptionId,
            int reps,
            int weight,
            int setNumber)?
        submitWeights,
    required TResult orElse(),
  }) {
    if (updateStateByIndex != null) {
      return updateStateByIndex(circuitIndex, exerciseIndex, index, weight);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_CalculateStates value) calculateStates,
    required TResult Function(_UpdateStateByIndex value) updateStateByIndex,
    required TResult Function(_SubmitWeights value) submitWeights,
  }) {
    return updateStateByIndex(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_CalculateStates value)? calculateStates,
    TResult? Function(_UpdateStateByIndex value)? updateStateByIndex,
    TResult? Function(_SubmitWeights value)? submitWeights,
  }) {
    return updateStateByIndex?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_CalculateStates value)? calculateStates,
    TResult Function(_UpdateStateByIndex value)? updateStateByIndex,
    TResult Function(_SubmitWeights value)? submitWeights,
    required TResult orElse(),
  }) {
    if (updateStateByIndex != null) {
      return updateStateByIndex(this);
    }
    return orElse();
  }
}

abstract class _UpdateStateByIndex implements OverviewEvent {
  const factory _UpdateStateByIndex(
      {required final int circuitIndex,
      required final int exerciseIndex,
      required final int index,
      required final int weight}) = _$UpdateStateByIndexImpl;

  int get circuitIndex;
  int get exerciseIndex;
  int get index;
  int get weight;

  /// Create a copy of OverviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateStateByIndexImplCopyWith<_$UpdateStateByIndexImpl> get copyWith =>
      throw _privateConstructorUsedError;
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
      String subscriptionId,
      int reps,
      int weight,
      int setNumber});
}

/// @nodoc
class __$$SubmitWeightsImplCopyWithImpl<$Res>
    extends _$OverviewEventCopyWithImpl<$Res, _$SubmitWeightsImpl>
    implements _$$SubmitWeightsImplCopyWith<$Res> {
  __$$SubmitWeightsImplCopyWithImpl(
      _$SubmitWeightsImpl _value, $Res Function(_$SubmitWeightsImpl) _then)
      : super(_value, _then);

  /// Create a copy of OverviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekNumber = null,
    Object? dayNumber = null,
    Object? circuitIndex = null,
    Object? workoutIndex = null,
    Object? subscriptionId = null,
    Object? reps = null,
    Object? weight = null,
    Object? setNumber = null,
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
      null == reps
          ? _value.reps
          : reps // ignore: cast_nullable_to_non_nullable
              as int,
      null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as int,
      null == setNumber
          ? _value.setNumber
          : setNumber // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$SubmitWeightsImpl implements _SubmitWeights {
  const _$SubmitWeightsImpl(
      this.weekNumber,
      this.dayNumber,
      this.circuitIndex,
      this.workoutIndex,
      this.subscriptionId,
      this.reps,
      this.weight,
      this.setNumber);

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
  final int reps;
  @override
  final int weight;
  @override
  final int setNumber;

  @override
  String toString() {
    return 'OverviewEvent.submitWeights(weekNumber: $weekNumber, dayNumber: $dayNumber, circuitIndex: $circuitIndex, workoutIndex: $workoutIndex, subscriptionId: $subscriptionId, reps: $reps, weight: $weight, setNumber: $setNumber)';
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
                other.subscriptionId == subscriptionId) &&
            (identical(other.reps, reps) || other.reps == reps) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.setNumber, setNumber) ||
                other.setNumber == setNumber));
  }

  @override
  int get hashCode => Object.hash(runtimeType, weekNumber, dayNumber,
      circuitIndex, workoutIndex, subscriptionId, reps, weight, setNumber);

  /// Create a copy of OverviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubmitWeightsImplCopyWith<_$SubmitWeightsImpl> get copyWith =>
      __$$SubmitWeightsImplCopyWithImpl<_$SubmitWeightsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int currentStoryCuirctIndex,
            int currentStoryExerciseIndex,
            int currentStorySetIndex,
            int totalCircuits,
            List<int> exercisesPerCircuit,
            Map<String, int> setsLengths,
            int weekNumber,
            int dayNumber)
        calculateStates,
    required TResult Function(
            int circuitIndex, int exerciseIndex, int index, int weight)
        updateStateByIndex,
    required TResult Function(
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            String subscriptionId,
            int reps,
            int weight,
            int setNumber)
        submitWeights,
  }) {
    return submitWeights(weekNumber, dayNumber, circuitIndex, workoutIndex,
        subscriptionId, reps, weight, setNumber);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int currentStoryCuirctIndex,
            int currentStoryExerciseIndex,
            int currentStorySetIndex,
            int totalCircuits,
            List<int> exercisesPerCircuit,
            Map<String, int> setsLengths,
            int weekNumber,
            int dayNumber)?
        calculateStates,
    TResult? Function(
            int circuitIndex, int exerciseIndex, int index, int weight)?
        updateStateByIndex,
    TResult? Function(
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            String subscriptionId,
            int reps,
            int weight,
            int setNumber)?
        submitWeights,
  }) {
    return submitWeights?.call(weekNumber, dayNumber, circuitIndex,
        workoutIndex, subscriptionId, reps, weight, setNumber);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(
            List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
            int currentStoryCuirctIndex,
            int currentStoryExerciseIndex,
            int currentStorySetIndex,
            int totalCircuits,
            List<int> exercisesPerCircuit,
            Map<String, int> setsLengths,
            int weekNumber,
            int dayNumber)?
        calculateStates,
    TResult Function(
            int circuitIndex, int exerciseIndex, int index, int weight)?
        updateStateByIndex,
    TResult Function(
            int weekNumber,
            int dayNumber,
            int circuitIndex,
            int workoutIndex,
            String subscriptionId,
            int reps,
            int weight,
            int setNumber)?
        submitWeights,
    required TResult orElse(),
  }) {
    if (submitWeights != null) {
      return submitWeights(weekNumber, dayNumber, circuitIndex, workoutIndex,
          subscriptionId, reps, weight, setNumber);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_CalculateStates value) calculateStates,
    required TResult Function(_UpdateStateByIndex value) updateStateByIndex,
    required TResult Function(_SubmitWeights value) submitWeights,
  }) {
    return submitWeights(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_CalculateStates value)? calculateStates,
    TResult? Function(_UpdateStateByIndex value)? updateStateByIndex,
    TResult? Function(_SubmitWeights value)? submitWeights,
  }) {
    return submitWeights?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_CalculateStates value)? calculateStates,
    TResult Function(_UpdateStateByIndex value)? updateStateByIndex,
    TResult Function(_SubmitWeights value)? submitWeights,
    required TResult orElse(),
  }) {
    if (submitWeights != null) {
      return submitWeights(this);
    }
    return orElse();
  }
}

abstract class _SubmitWeights implements OverviewEvent {
  const factory _SubmitWeights(
      final int weekNumber,
      final int dayNumber,
      final int circuitIndex,
      final int workoutIndex,
      final String subscriptionId,
      final int reps,
      final int weight,
      final int setNumber) = _$SubmitWeightsImpl;

  int get weekNumber;
  int get dayNumber;
  int get circuitIndex;
  int get workoutIndex;
  String get subscriptionId;
  int get reps;
  int get weight;
  int get setNumber;

  /// Create a copy of OverviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubmitWeightsImplCopyWith<_$SubmitWeightsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$OverviewState {
  List<WrokoutSetState> get states => throw _privateConstructorUsedError;
  Map<String, List<WrokoutSetState>> get allStates =>
      throw _privateConstructorUsedError;
  Map<String, List<int>> get allWeights => throw _privateConstructorUsedError;
  bool get isButtonActive => throw _privateConstructorUsedError;
  List<int> get weights => throw _privateConstructorUsedError;
  bool get isSubmitted => throw _privateConstructorUsedError;
  RequestState get requestState => throw _privateConstructorUsedError;
  String? get errorMsg => throw _privateConstructorUsedError;
  ProgressResponseModel? get progressResponse =>
      throw _privateConstructorUsedError;
  List<Map<String, dynamic>> get sets => throw _privateConstructorUsedError;

  /// Create a copy of OverviewState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OverviewStateCopyWith<OverviewState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OverviewStateCopyWith<$Res> {
  factory $OverviewStateCopyWith(
          OverviewState value, $Res Function(OverviewState) then) =
      _$OverviewStateCopyWithImpl<$Res, OverviewState>;
  @useResult
  $Res call(
      {List<WrokoutSetState> states,
      Map<String, List<WrokoutSetState>> allStates,
      Map<String, List<int>> allWeights,
      bool isButtonActive,
      List<int> weights,
      bool isSubmitted,
      RequestState requestState,
      String? errorMsg,
      ProgressResponseModel? progressResponse,
      List<Map<String, dynamic>> sets});

  $ProgressResponseModelCopyWith<$Res>? get progressResponse;
}

/// @nodoc
class _$OverviewStateCopyWithImpl<$Res, $Val extends OverviewState>
    implements $OverviewStateCopyWith<$Res> {
  _$OverviewStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OverviewState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? states = null,
    Object? allStates = null,
    Object? allWeights = null,
    Object? isButtonActive = null,
    Object? weights = null,
    Object? isSubmitted = null,
    Object? requestState = null,
    Object? errorMsg = freezed,
    Object? progressResponse = freezed,
    Object? sets = null,
  }) {
    return _then(_value.copyWith(
      states: null == states
          ? _value.states
          : states // ignore: cast_nullable_to_non_nullable
              as List<WrokoutSetState>,
      allStates: null == allStates
          ? _value.allStates
          : allStates // ignore: cast_nullable_to_non_nullable
              as Map<String, List<WrokoutSetState>>,
      allWeights: null == allWeights
          ? _value.allWeights
          : allWeights // ignore: cast_nullable_to_non_nullable
              as Map<String, List<int>>,
      isButtonActive: null == isButtonActive
          ? _value.isButtonActive
          : isButtonActive // ignore: cast_nullable_to_non_nullable
              as bool,
      weights: null == weights
          ? _value.weights
          : weights // ignore: cast_nullable_to_non_nullable
              as List<int>,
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
      sets: null == sets
          ? _value.sets
          : sets // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
    ) as $Val);
  }

  /// Create a copy of OverviewState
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
abstract class _$$OverviewStateImplCopyWith<$Res>
    implements $OverviewStateCopyWith<$Res> {
  factory _$$OverviewStateImplCopyWith(
          _$OverviewStateImpl value, $Res Function(_$OverviewStateImpl) then) =
      __$$OverviewStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<WrokoutSetState> states,
      Map<String, List<WrokoutSetState>> allStates,
      Map<String, List<int>> allWeights,
      bool isButtonActive,
      List<int> weights,
      bool isSubmitted,
      RequestState requestState,
      String? errorMsg,
      ProgressResponseModel? progressResponse,
      List<Map<String, dynamic>> sets});

  @override
  $ProgressResponseModelCopyWith<$Res>? get progressResponse;
}

/// @nodoc
class __$$OverviewStateImplCopyWithImpl<$Res>
    extends _$OverviewStateCopyWithImpl<$Res, _$OverviewStateImpl>
    implements _$$OverviewStateImplCopyWith<$Res> {
  __$$OverviewStateImplCopyWithImpl(
      _$OverviewStateImpl _value, $Res Function(_$OverviewStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of OverviewState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? states = null,
    Object? allStates = null,
    Object? allWeights = null,
    Object? isButtonActive = null,
    Object? weights = null,
    Object? isSubmitted = null,
    Object? requestState = null,
    Object? errorMsg = freezed,
    Object? progressResponse = freezed,
    Object? sets = null,
  }) {
    return _then(_$OverviewStateImpl(
      states: null == states
          ? _value._states
          : states // ignore: cast_nullable_to_non_nullable
              as List<WrokoutSetState>,
      allStates: null == allStates
          ? _value._allStates
          : allStates // ignore: cast_nullable_to_non_nullable
              as Map<String, List<WrokoutSetState>>,
      allWeights: null == allWeights
          ? _value._allWeights
          : allWeights // ignore: cast_nullable_to_non_nullable
              as Map<String, List<int>>,
      isButtonActive: null == isButtonActive
          ? _value.isButtonActive
          : isButtonActive // ignore: cast_nullable_to_non_nullable
              as bool,
      weights: null == weights
          ? _value._weights
          : weights // ignore: cast_nullable_to_non_nullable
              as List<int>,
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
      sets: null == sets
          ? _value._sets
          : sets // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
    ));
  }
}

/// @nodoc

class _$OverviewStateImpl implements _OverviewState {
  const _$OverviewStateImpl(
      {final List<WrokoutSetState> states = const [],
      final Map<String, List<WrokoutSetState>> allStates = const {},
      final Map<String, List<int>> allWeights = const {},
      this.isButtonActive = false,
      final List<int> weights = const [],
      this.isSubmitted = false,
      this.requestState = RequestState.init,
      this.errorMsg,
      this.progressResponse,
      final List<Map<String, dynamic>> sets = const []})
      : _states = states,
        _allStates = allStates,
        _allWeights = allWeights,
        _weights = weights,
        _sets = sets;

  final List<WrokoutSetState> _states;
  @override
  @JsonKey()
  List<WrokoutSetState> get states {
    if (_states is EqualUnmodifiableListView) return _states;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_states);
  }

  final Map<String, List<WrokoutSetState>> _allStates;
  @override
  @JsonKey()
  Map<String, List<WrokoutSetState>> get allStates {
    if (_allStates is EqualUnmodifiableMapView) return _allStates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_allStates);
  }

  final Map<String, List<int>> _allWeights;
  @override
  @JsonKey()
  Map<String, List<int>> get allWeights {
    if (_allWeights is EqualUnmodifiableMapView) return _allWeights;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_allWeights);
  }

  @override
  @JsonKey()
  final bool isButtonActive;
  final List<int> _weights;
  @override
  @JsonKey()
  List<int> get weights {
    if (_weights is EqualUnmodifiableListView) return _weights;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_weights);
  }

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
  final List<Map<String, dynamic>> _sets;
  @override
  @JsonKey()
  List<Map<String, dynamic>> get sets {
    if (_sets is EqualUnmodifiableListView) return _sets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sets);
  }

  @override
  String toString() {
    return 'OverviewState(states: $states, allStates: $allStates, allWeights: $allWeights, isButtonActive: $isButtonActive, weights: $weights, isSubmitted: $isSubmitted, requestState: $requestState, errorMsg: $errorMsg, progressResponse: $progressResponse, sets: $sets)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OverviewStateImpl &&
            const DeepCollectionEquality().equals(other._states, _states) &&
            const DeepCollectionEquality()
                .equals(other._allStates, _allStates) &&
            const DeepCollectionEquality()
                .equals(other._allWeights, _allWeights) &&
            (identical(other.isButtonActive, isButtonActive) ||
                other.isButtonActive == isButtonActive) &&
            const DeepCollectionEquality().equals(other._weights, _weights) &&
            (identical(other.isSubmitted, isSubmitted) ||
                other.isSubmitted == isSubmitted) &&
            (identical(other.requestState, requestState) ||
                other.requestState == requestState) &&
            (identical(other.errorMsg, errorMsg) ||
                other.errorMsg == errorMsg) &&
            (identical(other.progressResponse, progressResponse) ||
                other.progressResponse == progressResponse) &&
            const DeepCollectionEquality().equals(other._sets, _sets));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_states),
      const DeepCollectionEquality().hash(_allStates),
      const DeepCollectionEquality().hash(_allWeights),
      isButtonActive,
      const DeepCollectionEquality().hash(_weights),
      isSubmitted,
      requestState,
      errorMsg,
      progressResponse,
      const DeepCollectionEquality().hash(_sets));

  /// Create a copy of OverviewState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OverviewStateImplCopyWith<_$OverviewStateImpl> get copyWith =>
      __$$OverviewStateImplCopyWithImpl<_$OverviewStateImpl>(this, _$identity);
}

abstract class _OverviewState implements OverviewState {
  const factory _OverviewState(
      {final List<WrokoutSetState> states,
      final Map<String, List<WrokoutSetState>> allStates,
      final Map<String, List<int>> allWeights,
      final bool isButtonActive,
      final List<int> weights,
      final bool isSubmitted,
      final RequestState requestState,
      final String? errorMsg,
      final ProgressResponseModel? progressResponse,
      final List<Map<String, dynamic>> sets}) = _$OverviewStateImpl;

  @override
  List<WrokoutSetState> get states;
  @override
  Map<String, List<WrokoutSetState>> get allStates;
  @override
  Map<String, List<int>> get allWeights;
  @override
  bool get isButtonActive;
  @override
  List<int> get weights;
  @override
  bool get isSubmitted;
  @override
  RequestState get requestState;
  @override
  String? get errorMsg;
  @override
  ProgressResponseModel? get progressResponse;
  @override
  List<Map<String, dynamic>> get sets;

  /// Create a copy of OverviewState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OverviewStateImplCopyWith<_$OverviewStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
