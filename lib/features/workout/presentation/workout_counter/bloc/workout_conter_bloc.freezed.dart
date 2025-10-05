// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_conter_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$WorkoutCounterEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() startCountdown,
    required TResult Function() tick,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? startCountdown,
    TResult? Function()? tick,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? startCountdown,
    TResult Function()? tick,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StartCountdown value) startCountdown,
    required TResult Function(Tick value) tick,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StartCountdown value)? startCountdown,
    TResult? Function(Tick value)? tick,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StartCountdown value)? startCountdown,
    TResult Function(Tick value)? tick,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutCounterEventCopyWith<$Res> {
  factory $WorkoutCounterEventCopyWith(
          WorkoutCounterEvent value, $Res Function(WorkoutCounterEvent) then) =
      _$WorkoutCounterEventCopyWithImpl<$Res, WorkoutCounterEvent>;
}

/// @nodoc
class _$WorkoutCounterEventCopyWithImpl<$Res, $Val extends WorkoutCounterEvent>
    implements $WorkoutCounterEventCopyWith<$Res> {
  _$WorkoutCounterEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutCounterEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartCountdownImplCopyWith<$Res> {
  factory _$$StartCountdownImplCopyWith(_$StartCountdownImpl value,
          $Res Function(_$StartCountdownImpl) then) =
      __$$StartCountdownImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StartCountdownImplCopyWithImpl<$Res>
    extends _$WorkoutCounterEventCopyWithImpl<$Res, _$StartCountdownImpl>
    implements _$$StartCountdownImplCopyWith<$Res> {
  __$$StartCountdownImplCopyWithImpl(
      _$StartCountdownImpl _value, $Res Function(_$StartCountdownImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkoutCounterEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartCountdownImpl implements StartCountdown {
  const _$StartCountdownImpl();

  @override
  String toString() {
    return 'WorkoutCounterEvent.startCountdown()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StartCountdownImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() startCountdown,
    required TResult Function() tick,
  }) {
    return startCountdown();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? startCountdown,
    TResult? Function()? tick,
  }) {
    return startCountdown?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? startCountdown,
    TResult Function()? tick,
    required TResult orElse(),
  }) {
    if (startCountdown != null) {
      return startCountdown();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StartCountdown value) startCountdown,
    required TResult Function(Tick value) tick,
  }) {
    return startCountdown(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StartCountdown value)? startCountdown,
    TResult? Function(Tick value)? tick,
  }) {
    return startCountdown?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StartCountdown value)? startCountdown,
    TResult Function(Tick value)? tick,
    required TResult orElse(),
  }) {
    if (startCountdown != null) {
      return startCountdown(this);
    }
    return orElse();
  }
}

abstract class StartCountdown implements WorkoutCounterEvent {
  const factory StartCountdown() = _$StartCountdownImpl;
}

/// @nodoc
abstract class _$$TickImplCopyWith<$Res> {
  factory _$$TickImplCopyWith(
          _$TickImpl value, $Res Function(_$TickImpl) then) =
      __$$TickImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TickImplCopyWithImpl<$Res>
    extends _$WorkoutCounterEventCopyWithImpl<$Res, _$TickImpl>
    implements _$$TickImplCopyWith<$Res> {
  __$$TickImplCopyWithImpl(_$TickImpl _value, $Res Function(_$TickImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkoutCounterEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TickImpl implements Tick {
  const _$TickImpl();

  @override
  String toString() {
    return 'WorkoutCounterEvent.tick()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$TickImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() startCountdown,
    required TResult Function() tick,
  }) {
    return tick();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? startCountdown,
    TResult? Function()? tick,
  }) {
    return tick?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? startCountdown,
    TResult Function()? tick,
    required TResult orElse(),
  }) {
    if (tick != null) {
      return tick();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StartCountdown value) startCountdown,
    required TResult Function(Tick value) tick,
  }) {
    return tick(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StartCountdown value)? startCountdown,
    TResult? Function(Tick value)? tick,
  }) {
    return tick?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StartCountdown value)? startCountdown,
    TResult Function(Tick value)? tick,
    required TResult orElse(),
  }) {
    if (tick != null) {
      return tick(this);
    }
    return orElse();
  }
}

abstract class Tick implements WorkoutCounterEvent {
  const factory Tick() = _$TickImpl;
}

/// @nodoc
mixin _$WorkoutCounterState {
  int get counter => throw _privateConstructorUsedError;
  bool get isCountdownComplete => throw _privateConstructorUsedError;

  /// Create a copy of WorkoutCounterState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkoutCounterStateCopyWith<WorkoutCounterState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutCounterStateCopyWith<$Res> {
  factory $WorkoutCounterStateCopyWith(
          WorkoutCounterState value, $Res Function(WorkoutCounterState) then) =
      _$WorkoutCounterStateCopyWithImpl<$Res, WorkoutCounterState>;
  @useResult
  $Res call({int counter, bool isCountdownComplete});
}

/// @nodoc
class _$WorkoutCounterStateCopyWithImpl<$Res, $Val extends WorkoutCounterState>
    implements $WorkoutCounterStateCopyWith<$Res> {
  _$WorkoutCounterStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutCounterState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? counter = null,
    Object? isCountdownComplete = null,
  }) {
    return _then(_value.copyWith(
      counter: null == counter
          ? _value.counter
          : counter // ignore: cast_nullable_to_non_nullable
              as int,
      isCountdownComplete: null == isCountdownComplete
          ? _value.isCountdownComplete
          : isCountdownComplete // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkoutCounterStateImplCopyWith<$Res>
    implements $WorkoutCounterStateCopyWith<$Res> {
  factory _$$WorkoutCounterStateImplCopyWith(_$WorkoutCounterStateImpl value,
          $Res Function(_$WorkoutCounterStateImpl) then) =
      __$$WorkoutCounterStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int counter, bool isCountdownComplete});
}

/// @nodoc
class __$$WorkoutCounterStateImplCopyWithImpl<$Res>
    extends _$WorkoutCounterStateCopyWithImpl<$Res, _$WorkoutCounterStateImpl>
    implements _$$WorkoutCounterStateImplCopyWith<$Res> {
  __$$WorkoutCounterStateImplCopyWithImpl(_$WorkoutCounterStateImpl _value,
      $Res Function(_$WorkoutCounterStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkoutCounterState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? counter = null,
    Object? isCountdownComplete = null,
  }) {
    return _then(_$WorkoutCounterStateImpl(
      counter: null == counter
          ? _value.counter
          : counter // ignore: cast_nullable_to_non_nullable
              as int,
      isCountdownComplete: null == isCountdownComplete
          ? _value.isCountdownComplete
          : isCountdownComplete // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$WorkoutCounterStateImpl implements _WorkoutCounterState {
  const _$WorkoutCounterStateImpl(
      {this.counter = 3, this.isCountdownComplete = false});

  @override
  @JsonKey()
  final int counter;
  @override
  @JsonKey()
  final bool isCountdownComplete;

  @override
  String toString() {
    return 'WorkoutCounterState(counter: $counter, isCountdownComplete: $isCountdownComplete)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutCounterStateImpl &&
            (identical(other.counter, counter) || other.counter == counter) &&
            (identical(other.isCountdownComplete, isCountdownComplete) ||
                other.isCountdownComplete == isCountdownComplete));
  }

  @override
  int get hashCode => Object.hash(runtimeType, counter, isCountdownComplete);

  /// Create a copy of WorkoutCounterState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutCounterStateImplCopyWith<_$WorkoutCounterStateImpl> get copyWith =>
      __$$WorkoutCounterStateImplCopyWithImpl<_$WorkoutCounterStateImpl>(
          this, _$identity);
}

abstract class _WorkoutCounterState implements WorkoutCounterState {
  const factory _WorkoutCounterState(
      {final int counter,
      final bool isCountdownComplete}) = _$WorkoutCounterStateImpl;

  @override
  int get counter;
  @override
  bool get isCountdownComplete;

  /// Create a copy of WorkoutCounterState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkoutCounterStateImplCopyWith<_$WorkoutCounterStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
