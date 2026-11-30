// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'story_status_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$StoryStatusEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool isPaused) changeStoryStatus,
    required TResult Function() startTimer,
    required TResult Function() stopTimer,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool isPaused)? changeStoryStatus,
    TResult? Function()? startTimer,
    TResult? Function()? stopTimer,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool isPaused)? changeStoryStatus,
    TResult Function()? startTimer,
    TResult Function()? stopTimer,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ChangeStoryStatus value) changeStoryStatus,
    required TResult Function(_StartTimer value) startTimer,
    required TResult Function(_StopTimer value) stopTimer,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult? Function(_StartTimer value)? startTimer,
    TResult? Function(_StopTimer value)? stopTimer,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult Function(_StartTimer value)? startTimer,
    TResult Function(_StopTimer value)? stopTimer,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoryStatusEventCopyWith<$Res> {
  factory $StoryStatusEventCopyWith(
    StoryStatusEvent value,
    $Res Function(StoryStatusEvent) then,
  ) = _$StoryStatusEventCopyWithImpl<$Res, StoryStatusEvent>;
}

/// @nodoc
class _$StoryStatusEventCopyWithImpl<$Res, $Val extends StoryStatusEvent>
    implements $StoryStatusEventCopyWith<$Res> {
  _$StoryStatusEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StoryStatusEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$ChangeStoryStatusImplCopyWith<$Res> {
  factory _$$ChangeStoryStatusImplCopyWith(
    _$ChangeStoryStatusImpl value,
    $Res Function(_$ChangeStoryStatusImpl) then,
  ) = __$$ChangeStoryStatusImplCopyWithImpl<$Res>;
  @useResult
  $Res call({bool isPaused});
}

/// @nodoc
class __$$ChangeStoryStatusImplCopyWithImpl<$Res>
    extends _$StoryStatusEventCopyWithImpl<$Res, _$ChangeStoryStatusImpl>
    implements _$$ChangeStoryStatusImplCopyWith<$Res> {
  __$$ChangeStoryStatusImplCopyWithImpl(
    _$ChangeStoryStatusImpl _value,
    $Res Function(_$ChangeStoryStatusImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StoryStatusEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? isPaused = null}) {
    return _then(
      _$ChangeStoryStatusImpl(
        null == isPaused
            ? _value.isPaused
            : isPaused // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$ChangeStoryStatusImpl implements _ChangeStoryStatus {
  const _$ChangeStoryStatusImpl(this.isPaused);

  @override
  final bool isPaused;

  @override
  String toString() {
    return 'StoryStatusEvent.changeStoryStatus(isPaused: $isPaused)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChangeStoryStatusImpl &&
            (identical(other.isPaused, isPaused) ||
                other.isPaused == isPaused));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isPaused);

  /// Create a copy of StoryStatusEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChangeStoryStatusImplCopyWith<_$ChangeStoryStatusImpl> get copyWith =>
      __$$ChangeStoryStatusImplCopyWithImpl<_$ChangeStoryStatusImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool isPaused) changeStoryStatus,
    required TResult Function() startTimer,
    required TResult Function() stopTimer,
  }) {
    return changeStoryStatus(isPaused);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool isPaused)? changeStoryStatus,
    TResult? Function()? startTimer,
    TResult? Function()? stopTimer,
  }) {
    return changeStoryStatus?.call(isPaused);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool isPaused)? changeStoryStatus,
    TResult Function()? startTimer,
    TResult Function()? stopTimer,
    required TResult orElse(),
  }) {
    if (changeStoryStatus != null) {
      return changeStoryStatus(isPaused);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ChangeStoryStatus value) changeStoryStatus,
    required TResult Function(_StartTimer value) startTimer,
    required TResult Function(_StopTimer value) stopTimer,
  }) {
    return changeStoryStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult? Function(_StartTimer value)? startTimer,
    TResult? Function(_StopTimer value)? stopTimer,
  }) {
    return changeStoryStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult Function(_StartTimer value)? startTimer,
    TResult Function(_StopTimer value)? stopTimer,
    required TResult orElse(),
  }) {
    if (changeStoryStatus != null) {
      return changeStoryStatus(this);
    }
    return orElse();
  }
}

abstract class _ChangeStoryStatus implements StoryStatusEvent {
  const factory _ChangeStoryStatus(bool isPaused) = _$ChangeStoryStatusImpl;

  bool get isPaused;

  /// Create a copy of StoryStatusEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChangeStoryStatusImplCopyWith<_$ChangeStoryStatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StartTimerImplCopyWith<$Res> {
  factory _$$StartTimerImplCopyWith(
    _$StartTimerImpl value,
    $Res Function(_$StartTimerImpl) then,
  ) = __$$StartTimerImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StartTimerImplCopyWithImpl<$Res>
    extends _$StoryStatusEventCopyWithImpl<$Res, _$StartTimerImpl>
    implements _$$StartTimerImplCopyWith<$Res> {
  __$$StartTimerImplCopyWithImpl(
    _$StartTimerImpl _value,
    $Res Function(_$StartTimerImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StoryStatusEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartTimerImpl implements _StartTimer {
  const _$StartTimerImpl();

  @override
  String toString() {
    return 'StoryStatusEvent.startTimer()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StartTimerImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool isPaused) changeStoryStatus,
    required TResult Function() startTimer,
    required TResult Function() stopTimer,
  }) {
    return startTimer();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool isPaused)? changeStoryStatus,
    TResult? Function()? startTimer,
    TResult? Function()? stopTimer,
  }) {
    return startTimer?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool isPaused)? changeStoryStatus,
    TResult Function()? startTimer,
    TResult Function()? stopTimer,
    required TResult orElse(),
  }) {
    if (startTimer != null) {
      return startTimer();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ChangeStoryStatus value) changeStoryStatus,
    required TResult Function(_StartTimer value) startTimer,
    required TResult Function(_StopTimer value) stopTimer,
  }) {
    return startTimer(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult? Function(_StartTimer value)? startTimer,
    TResult? Function(_StopTimer value)? stopTimer,
  }) {
    return startTimer?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult Function(_StartTimer value)? startTimer,
    TResult Function(_StopTimer value)? stopTimer,
    required TResult orElse(),
  }) {
    if (startTimer != null) {
      return startTimer(this);
    }
    return orElse();
  }
}

abstract class _StartTimer implements StoryStatusEvent {
  const factory _StartTimer() = _$StartTimerImpl;
}

/// @nodoc
abstract class _$$StopTimerImplCopyWith<$Res> {
  factory _$$StopTimerImplCopyWith(
    _$StopTimerImpl value,
    $Res Function(_$StopTimerImpl) then,
  ) = __$$StopTimerImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StopTimerImplCopyWithImpl<$Res>
    extends _$StoryStatusEventCopyWithImpl<$Res, _$StopTimerImpl>
    implements _$$StopTimerImplCopyWith<$Res> {
  __$$StopTimerImplCopyWithImpl(
    _$StopTimerImpl _value,
    $Res Function(_$StopTimerImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StoryStatusEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StopTimerImpl implements _StopTimer {
  const _$StopTimerImpl();

  @override
  String toString() {
    return 'StoryStatusEvent.stopTimer()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StopTimerImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool isPaused) changeStoryStatus,
    required TResult Function() startTimer,
    required TResult Function() stopTimer,
  }) {
    return stopTimer();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool isPaused)? changeStoryStatus,
    TResult? Function()? startTimer,
    TResult? Function()? stopTimer,
  }) {
    return stopTimer?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool isPaused)? changeStoryStatus,
    TResult Function()? startTimer,
    TResult Function()? stopTimer,
    required TResult orElse(),
  }) {
    if (stopTimer != null) {
      return stopTimer();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ChangeStoryStatus value) changeStoryStatus,
    required TResult Function(_StartTimer value) startTimer,
    required TResult Function(_StopTimer value) stopTimer,
  }) {
    return stopTimer(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult? Function(_StartTimer value)? startTimer,
    TResult? Function(_StopTimer value)? stopTimer,
  }) {
    return stopTimer?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult Function(_StartTimer value)? startTimer,
    TResult Function(_StopTimer value)? stopTimer,
    required TResult orElse(),
  }) {
    if (stopTimer != null) {
      return stopTimer(this);
    }
    return orElse();
  }
}

abstract class _StopTimer implements StoryStatusEvent {
  const factory _StopTimer() = _$StopTimerImpl;
}

/// @nodoc
mixin _$StoryStatusState {
  bool get isPaused => throw _privateConstructorUsedError;
  int get elapsedTime => throw _privateConstructorUsedError;

  /// Create a copy of StoryStatusState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StoryStatusStateCopyWith<StoryStatusState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoryStatusStateCopyWith<$Res> {
  factory $StoryStatusStateCopyWith(
    StoryStatusState value,
    $Res Function(StoryStatusState) then,
  ) = _$StoryStatusStateCopyWithImpl<$Res, StoryStatusState>;
  @useResult
  $Res call({bool isPaused, int elapsedTime});
}

/// @nodoc
class _$StoryStatusStateCopyWithImpl<$Res, $Val extends StoryStatusState>
    implements $StoryStatusStateCopyWith<$Res> {
  _$StoryStatusStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StoryStatusState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? isPaused = null, Object? elapsedTime = null}) {
    return _then(
      _value.copyWith(
        isPaused: null == isPaused
            ? _value.isPaused
            : isPaused // ignore: cast_nullable_to_non_nullable
                  as bool,
        elapsedTime: null == elapsedTime
            ? _value.elapsedTime
            : elapsedTime // ignore: cast_nullable_to_non_nullable
                  as int,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StoryStatusStateImplCopyWith<$Res>
    implements $StoryStatusStateCopyWith<$Res> {
  factory _$$StoryStatusStateImplCopyWith(
    _$StoryStatusStateImpl value,
    $Res Function(_$StoryStatusStateImpl) then,
  ) = __$$StoryStatusStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isPaused, int elapsedTime});
}

/// @nodoc
class __$$StoryStatusStateImplCopyWithImpl<$Res>
    extends _$StoryStatusStateCopyWithImpl<$Res, _$StoryStatusStateImpl>
    implements _$$StoryStatusStateImplCopyWith<$Res> {
  __$$StoryStatusStateImplCopyWithImpl(
    _$StoryStatusStateImpl _value,
    $Res Function(_$StoryStatusStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StoryStatusState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? isPaused = null, Object? elapsedTime = null}) {
    return _then(
      _$StoryStatusStateImpl(
        isPaused: null == isPaused
            ? _value.isPaused
            : isPaused // ignore: cast_nullable_to_non_nullable
                  as bool,
        elapsedTime: null == elapsedTime
            ? _value.elapsedTime
            : elapsedTime // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$StoryStatusStateImpl implements _StoryStatusState {
  const _$StoryStatusStateImpl({this.isPaused = false, this.elapsedTime = 0});

  @override
  @JsonKey()
  final bool isPaused;
  @override
  @JsonKey()
  final int elapsedTime;

  @override
  String toString() {
    return 'StoryStatusState(isPaused: $isPaused, elapsedTime: $elapsedTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryStatusStateImpl &&
            (identical(other.isPaused, isPaused) ||
                other.isPaused == isPaused) &&
            (identical(other.elapsedTime, elapsedTime) ||
                other.elapsedTime == elapsedTime));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isPaused, elapsedTime);

  /// Create a copy of StoryStatusState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoryStatusStateImplCopyWith<_$StoryStatusStateImpl> get copyWith =>
      __$$StoryStatusStateImplCopyWithImpl<_$StoryStatusStateImpl>(
        this,
        _$identity,
      );
}

abstract class _StoryStatusState implements StoryStatusState {
  const factory _StoryStatusState({bool isPaused, int elapsedTime}) =
      _$StoryStatusStateImpl;

  @override
  bool get isPaused;
  @override
  int get elapsedTime;

  /// Create a copy of StoryStatusState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoryStatusStateImplCopyWith<_$StoryStatusStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
