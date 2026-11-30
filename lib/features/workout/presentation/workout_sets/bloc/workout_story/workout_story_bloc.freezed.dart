// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_story_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$WorkoutStoryEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(SubscriptionModel subscription)
    setStoriesSetsModels,
    required TResult Function(DayModel day) getTotalNumberOfSets,
    required TResult Function(bool isFinish) changeFinishStatus,
    required TResult Function(bool isPaused) changeStoryStatus,
    required TResult Function(int index, int weight) updateSetWeight,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(SubscriptionModel subscription)? setStoriesSetsModels,
    TResult? Function(DayModel day)? getTotalNumberOfSets,
    TResult? Function(bool isFinish)? changeFinishStatus,
    TResult? Function(bool isPaused)? changeStoryStatus,
    TResult? Function(int index, int weight)? updateSetWeight,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(SubscriptionModel subscription)? setStoriesSetsModels,
    TResult Function(DayModel day)? getTotalNumberOfSets,
    TResult Function(bool isFinish)? changeFinishStatus,
    TResult Function(bool isPaused)? changeStoryStatus,
    TResult Function(int index, int weight)? updateSetWeight,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetStoriesSetsModels value) setStoriesSetsModels,
    required TResult Function(_GetTotalNumberOfSets value) getTotalNumberOfSets,
    required TResult Function(_ChangeFinishStatus value) changeFinishStatus,
    required TResult Function(_ChangeStoryStatus value) changeStoryStatus,
    required TResult Function(_UpdateSetWeight value) updateSetWeight,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetStoriesSetsModels value)? setStoriesSetsModels,
    TResult? Function(_GetTotalNumberOfSets value)? getTotalNumberOfSets,
    TResult? Function(_ChangeFinishStatus value)? changeFinishStatus,
    TResult? Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult? Function(_UpdateSetWeight value)? updateSetWeight,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetStoriesSetsModels value)? setStoriesSetsModels,
    TResult Function(_GetTotalNumberOfSets value)? getTotalNumberOfSets,
    TResult Function(_ChangeFinishStatus value)? changeFinishStatus,
    TResult Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult Function(_UpdateSetWeight value)? updateSetWeight,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutStoryEventCopyWith<$Res> {
  factory $WorkoutStoryEventCopyWith(
    WorkoutStoryEvent value,
    $Res Function(WorkoutStoryEvent) then,
  ) = _$WorkoutStoryEventCopyWithImpl<$Res, WorkoutStoryEvent>;
}

/// @nodoc
class _$WorkoutStoryEventCopyWithImpl<$Res, $Val extends WorkoutStoryEvent>
    implements $WorkoutStoryEventCopyWith<$Res> {
  _$WorkoutStoryEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutStoryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$SetStoriesSetsModelsImplCopyWith<$Res> {
  factory _$$SetStoriesSetsModelsImplCopyWith(
    _$SetStoriesSetsModelsImpl value,
    $Res Function(_$SetStoriesSetsModelsImpl) then,
  ) = __$$SetStoriesSetsModelsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({SubscriptionModel subscription});

  $SubscriptionModelCopyWith<$Res> get subscription;
}

/// @nodoc
class __$$SetStoriesSetsModelsImplCopyWithImpl<$Res>
    extends _$WorkoutStoryEventCopyWithImpl<$Res, _$SetStoriesSetsModelsImpl>
    implements _$$SetStoriesSetsModelsImplCopyWith<$Res> {
  __$$SetStoriesSetsModelsImplCopyWithImpl(
    _$SetStoriesSetsModelsImpl _value,
    $Res Function(_$SetStoriesSetsModelsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkoutStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? subscription = null}) {
    return _then(
      _$SetStoriesSetsModelsImpl(
        null == subscription
            ? _value.subscription
            : subscription // ignore: cast_nullable_to_non_nullable
                  as SubscriptionModel,
      ),
    );
  }

  /// Create a copy of WorkoutStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionModelCopyWith<$Res> get subscription {
    return $SubscriptionModelCopyWith<$Res>(_value.subscription, (value) {
      return _then(_value.copyWith(subscription: value));
    });
  }
}

/// @nodoc

class _$SetStoriesSetsModelsImpl implements _SetStoriesSetsModels {
  const _$SetStoriesSetsModelsImpl(this.subscription);

  @override
  final SubscriptionModel subscription;

  @override
  String toString() {
    return 'WorkoutStoryEvent.setStoriesSetsModels(subscription: $subscription)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetStoriesSetsModelsImpl &&
            (identical(other.subscription, subscription) ||
                other.subscription == subscription));
  }

  @override
  int get hashCode => Object.hash(runtimeType, subscription);

  /// Create a copy of WorkoutStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetStoriesSetsModelsImplCopyWith<_$SetStoriesSetsModelsImpl>
  get copyWith =>
      __$$SetStoriesSetsModelsImplCopyWithImpl<_$SetStoriesSetsModelsImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(SubscriptionModel subscription)
    setStoriesSetsModels,
    required TResult Function(DayModel day) getTotalNumberOfSets,
    required TResult Function(bool isFinish) changeFinishStatus,
    required TResult Function(bool isPaused) changeStoryStatus,
    required TResult Function(int index, int weight) updateSetWeight,
  }) {
    return setStoriesSetsModels(subscription);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(SubscriptionModel subscription)? setStoriesSetsModels,
    TResult? Function(DayModel day)? getTotalNumberOfSets,
    TResult? Function(bool isFinish)? changeFinishStatus,
    TResult? Function(bool isPaused)? changeStoryStatus,
    TResult? Function(int index, int weight)? updateSetWeight,
  }) {
    return setStoriesSetsModels?.call(subscription);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(SubscriptionModel subscription)? setStoriesSetsModels,
    TResult Function(DayModel day)? getTotalNumberOfSets,
    TResult Function(bool isFinish)? changeFinishStatus,
    TResult Function(bool isPaused)? changeStoryStatus,
    TResult Function(int index, int weight)? updateSetWeight,
    required TResult orElse(),
  }) {
    if (setStoriesSetsModels != null) {
      return setStoriesSetsModels(subscription);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetStoriesSetsModels value) setStoriesSetsModels,
    required TResult Function(_GetTotalNumberOfSets value) getTotalNumberOfSets,
    required TResult Function(_ChangeFinishStatus value) changeFinishStatus,
    required TResult Function(_ChangeStoryStatus value) changeStoryStatus,
    required TResult Function(_UpdateSetWeight value) updateSetWeight,
  }) {
    return setStoriesSetsModels(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetStoriesSetsModels value)? setStoriesSetsModels,
    TResult? Function(_GetTotalNumberOfSets value)? getTotalNumberOfSets,
    TResult? Function(_ChangeFinishStatus value)? changeFinishStatus,
    TResult? Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult? Function(_UpdateSetWeight value)? updateSetWeight,
  }) {
    return setStoriesSetsModels?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetStoriesSetsModels value)? setStoriesSetsModels,
    TResult Function(_GetTotalNumberOfSets value)? getTotalNumberOfSets,
    TResult Function(_ChangeFinishStatus value)? changeFinishStatus,
    TResult Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult Function(_UpdateSetWeight value)? updateSetWeight,
    required TResult orElse(),
  }) {
    if (setStoriesSetsModels != null) {
      return setStoriesSetsModels(this);
    }
    return orElse();
  }
}

abstract class _SetStoriesSetsModels implements WorkoutStoryEvent {
  const factory _SetStoriesSetsModels(SubscriptionModel subscription) =
      _$SetStoriesSetsModelsImpl;

  SubscriptionModel get subscription;

  /// Create a copy of WorkoutStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetStoriesSetsModelsImplCopyWith<_$SetStoriesSetsModelsImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetTotalNumberOfSetsImplCopyWith<$Res> {
  factory _$$GetTotalNumberOfSetsImplCopyWith(
    _$GetTotalNumberOfSetsImpl value,
    $Res Function(_$GetTotalNumberOfSetsImpl) then,
  ) = __$$GetTotalNumberOfSetsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({DayModel day});

  $DayModelCopyWith<$Res> get day;
}

/// @nodoc
class __$$GetTotalNumberOfSetsImplCopyWithImpl<$Res>
    extends _$WorkoutStoryEventCopyWithImpl<$Res, _$GetTotalNumberOfSetsImpl>
    implements _$$GetTotalNumberOfSetsImplCopyWith<$Res> {
  __$$GetTotalNumberOfSetsImplCopyWithImpl(
    _$GetTotalNumberOfSetsImpl _value,
    $Res Function(_$GetTotalNumberOfSetsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkoutStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? day = null}) {
    return _then(
      _$GetTotalNumberOfSetsImpl(
        null == day
            ? _value.day
            : day // ignore: cast_nullable_to_non_nullable
                  as DayModel,
      ),
    );
  }

  /// Create a copy of WorkoutStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DayModelCopyWith<$Res> get day {
    return $DayModelCopyWith<$Res>(_value.day, (value) {
      return _then(_value.copyWith(day: value));
    });
  }
}

/// @nodoc

class _$GetTotalNumberOfSetsImpl implements _GetTotalNumberOfSets {
  const _$GetTotalNumberOfSetsImpl(this.day);

  @override
  final DayModel day;

  @override
  String toString() {
    return 'WorkoutStoryEvent.getTotalNumberOfSets(day: $day)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetTotalNumberOfSetsImpl &&
            (identical(other.day, day) || other.day == day));
  }

  @override
  int get hashCode => Object.hash(runtimeType, day);

  /// Create a copy of WorkoutStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetTotalNumberOfSetsImplCopyWith<_$GetTotalNumberOfSetsImpl>
  get copyWith =>
      __$$GetTotalNumberOfSetsImplCopyWithImpl<_$GetTotalNumberOfSetsImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(SubscriptionModel subscription)
    setStoriesSetsModels,
    required TResult Function(DayModel day) getTotalNumberOfSets,
    required TResult Function(bool isFinish) changeFinishStatus,
    required TResult Function(bool isPaused) changeStoryStatus,
    required TResult Function(int index, int weight) updateSetWeight,
  }) {
    return getTotalNumberOfSets(day);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(SubscriptionModel subscription)? setStoriesSetsModels,
    TResult? Function(DayModel day)? getTotalNumberOfSets,
    TResult? Function(bool isFinish)? changeFinishStatus,
    TResult? Function(bool isPaused)? changeStoryStatus,
    TResult? Function(int index, int weight)? updateSetWeight,
  }) {
    return getTotalNumberOfSets?.call(day);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(SubscriptionModel subscription)? setStoriesSetsModels,
    TResult Function(DayModel day)? getTotalNumberOfSets,
    TResult Function(bool isFinish)? changeFinishStatus,
    TResult Function(bool isPaused)? changeStoryStatus,
    TResult Function(int index, int weight)? updateSetWeight,
    required TResult orElse(),
  }) {
    if (getTotalNumberOfSets != null) {
      return getTotalNumberOfSets(day);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetStoriesSetsModels value) setStoriesSetsModels,
    required TResult Function(_GetTotalNumberOfSets value) getTotalNumberOfSets,
    required TResult Function(_ChangeFinishStatus value) changeFinishStatus,
    required TResult Function(_ChangeStoryStatus value) changeStoryStatus,
    required TResult Function(_UpdateSetWeight value) updateSetWeight,
  }) {
    return getTotalNumberOfSets(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetStoriesSetsModels value)? setStoriesSetsModels,
    TResult? Function(_GetTotalNumberOfSets value)? getTotalNumberOfSets,
    TResult? Function(_ChangeFinishStatus value)? changeFinishStatus,
    TResult? Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult? Function(_UpdateSetWeight value)? updateSetWeight,
  }) {
    return getTotalNumberOfSets?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetStoriesSetsModels value)? setStoriesSetsModels,
    TResult Function(_GetTotalNumberOfSets value)? getTotalNumberOfSets,
    TResult Function(_ChangeFinishStatus value)? changeFinishStatus,
    TResult Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult Function(_UpdateSetWeight value)? updateSetWeight,
    required TResult orElse(),
  }) {
    if (getTotalNumberOfSets != null) {
      return getTotalNumberOfSets(this);
    }
    return orElse();
  }
}

abstract class _GetTotalNumberOfSets implements WorkoutStoryEvent {
  const factory _GetTotalNumberOfSets(DayModel day) =
      _$GetTotalNumberOfSetsImpl;

  DayModel get day;

  /// Create a copy of WorkoutStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetTotalNumberOfSetsImplCopyWith<_$GetTotalNumberOfSetsImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ChangeFinishStatusImplCopyWith<$Res> {
  factory _$$ChangeFinishStatusImplCopyWith(
    _$ChangeFinishStatusImpl value,
    $Res Function(_$ChangeFinishStatusImpl) then,
  ) = __$$ChangeFinishStatusImplCopyWithImpl<$Res>;
  @useResult
  $Res call({bool isFinish});
}

/// @nodoc
class __$$ChangeFinishStatusImplCopyWithImpl<$Res>
    extends _$WorkoutStoryEventCopyWithImpl<$Res, _$ChangeFinishStatusImpl>
    implements _$$ChangeFinishStatusImplCopyWith<$Res> {
  __$$ChangeFinishStatusImplCopyWithImpl(
    _$ChangeFinishStatusImpl _value,
    $Res Function(_$ChangeFinishStatusImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkoutStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? isFinish = null}) {
    return _then(
      _$ChangeFinishStatusImpl(
        null == isFinish
            ? _value.isFinish
            : isFinish // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$ChangeFinishStatusImpl implements _ChangeFinishStatus {
  const _$ChangeFinishStatusImpl(this.isFinish);

  @override
  final bool isFinish;

  @override
  String toString() {
    return 'WorkoutStoryEvent.changeFinishStatus(isFinish: $isFinish)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChangeFinishStatusImpl &&
            (identical(other.isFinish, isFinish) ||
                other.isFinish == isFinish));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isFinish);

  /// Create a copy of WorkoutStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChangeFinishStatusImplCopyWith<_$ChangeFinishStatusImpl> get copyWith =>
      __$$ChangeFinishStatusImplCopyWithImpl<_$ChangeFinishStatusImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(SubscriptionModel subscription)
    setStoriesSetsModels,
    required TResult Function(DayModel day) getTotalNumberOfSets,
    required TResult Function(bool isFinish) changeFinishStatus,
    required TResult Function(bool isPaused) changeStoryStatus,
    required TResult Function(int index, int weight) updateSetWeight,
  }) {
    return changeFinishStatus(isFinish);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(SubscriptionModel subscription)? setStoriesSetsModels,
    TResult? Function(DayModel day)? getTotalNumberOfSets,
    TResult? Function(bool isFinish)? changeFinishStatus,
    TResult? Function(bool isPaused)? changeStoryStatus,
    TResult? Function(int index, int weight)? updateSetWeight,
  }) {
    return changeFinishStatus?.call(isFinish);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(SubscriptionModel subscription)? setStoriesSetsModels,
    TResult Function(DayModel day)? getTotalNumberOfSets,
    TResult Function(bool isFinish)? changeFinishStatus,
    TResult Function(bool isPaused)? changeStoryStatus,
    TResult Function(int index, int weight)? updateSetWeight,
    required TResult orElse(),
  }) {
    if (changeFinishStatus != null) {
      return changeFinishStatus(isFinish);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetStoriesSetsModels value) setStoriesSetsModels,
    required TResult Function(_GetTotalNumberOfSets value) getTotalNumberOfSets,
    required TResult Function(_ChangeFinishStatus value) changeFinishStatus,
    required TResult Function(_ChangeStoryStatus value) changeStoryStatus,
    required TResult Function(_UpdateSetWeight value) updateSetWeight,
  }) {
    return changeFinishStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetStoriesSetsModels value)? setStoriesSetsModels,
    TResult? Function(_GetTotalNumberOfSets value)? getTotalNumberOfSets,
    TResult? Function(_ChangeFinishStatus value)? changeFinishStatus,
    TResult? Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult? Function(_UpdateSetWeight value)? updateSetWeight,
  }) {
    return changeFinishStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetStoriesSetsModels value)? setStoriesSetsModels,
    TResult Function(_GetTotalNumberOfSets value)? getTotalNumberOfSets,
    TResult Function(_ChangeFinishStatus value)? changeFinishStatus,
    TResult Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult Function(_UpdateSetWeight value)? updateSetWeight,
    required TResult orElse(),
  }) {
    if (changeFinishStatus != null) {
      return changeFinishStatus(this);
    }
    return orElse();
  }
}

abstract class _ChangeFinishStatus implements WorkoutStoryEvent {
  const factory _ChangeFinishStatus(bool isFinish) = _$ChangeFinishStatusImpl;

  bool get isFinish;

  /// Create a copy of WorkoutStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChangeFinishStatusImplCopyWith<_$ChangeFinishStatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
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
    extends _$WorkoutStoryEventCopyWithImpl<$Res, _$ChangeStoryStatusImpl>
    implements _$$ChangeStoryStatusImplCopyWith<$Res> {
  __$$ChangeStoryStatusImplCopyWithImpl(
    _$ChangeStoryStatusImpl _value,
    $Res Function(_$ChangeStoryStatusImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkoutStoryEvent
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
    return 'WorkoutStoryEvent.changeStoryStatus(isPaused: $isPaused)';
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

  /// Create a copy of WorkoutStoryEvent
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
    required TResult Function(SubscriptionModel subscription)
    setStoriesSetsModels,
    required TResult Function(DayModel day) getTotalNumberOfSets,
    required TResult Function(bool isFinish) changeFinishStatus,
    required TResult Function(bool isPaused) changeStoryStatus,
    required TResult Function(int index, int weight) updateSetWeight,
  }) {
    return changeStoryStatus(isPaused);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(SubscriptionModel subscription)? setStoriesSetsModels,
    TResult? Function(DayModel day)? getTotalNumberOfSets,
    TResult? Function(bool isFinish)? changeFinishStatus,
    TResult? Function(bool isPaused)? changeStoryStatus,
    TResult? Function(int index, int weight)? updateSetWeight,
  }) {
    return changeStoryStatus?.call(isPaused);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(SubscriptionModel subscription)? setStoriesSetsModels,
    TResult Function(DayModel day)? getTotalNumberOfSets,
    TResult Function(bool isFinish)? changeFinishStatus,
    TResult Function(bool isPaused)? changeStoryStatus,
    TResult Function(int index, int weight)? updateSetWeight,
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
    required TResult Function(_SetStoriesSetsModels value) setStoriesSetsModels,
    required TResult Function(_GetTotalNumberOfSets value) getTotalNumberOfSets,
    required TResult Function(_ChangeFinishStatus value) changeFinishStatus,
    required TResult Function(_ChangeStoryStatus value) changeStoryStatus,
    required TResult Function(_UpdateSetWeight value) updateSetWeight,
  }) {
    return changeStoryStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetStoriesSetsModels value)? setStoriesSetsModels,
    TResult? Function(_GetTotalNumberOfSets value)? getTotalNumberOfSets,
    TResult? Function(_ChangeFinishStatus value)? changeFinishStatus,
    TResult? Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult? Function(_UpdateSetWeight value)? updateSetWeight,
  }) {
    return changeStoryStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetStoriesSetsModels value)? setStoriesSetsModels,
    TResult Function(_GetTotalNumberOfSets value)? getTotalNumberOfSets,
    TResult Function(_ChangeFinishStatus value)? changeFinishStatus,
    TResult Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult Function(_UpdateSetWeight value)? updateSetWeight,
    required TResult orElse(),
  }) {
    if (changeStoryStatus != null) {
      return changeStoryStatus(this);
    }
    return orElse();
  }
}

abstract class _ChangeStoryStatus implements WorkoutStoryEvent {
  const factory _ChangeStoryStatus(bool isPaused) = _$ChangeStoryStatusImpl;

  bool get isPaused;

  /// Create a copy of WorkoutStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChangeStoryStatusImplCopyWith<_$ChangeStoryStatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateSetWeightImplCopyWith<$Res> {
  factory _$$UpdateSetWeightImplCopyWith(
    _$UpdateSetWeightImpl value,
    $Res Function(_$UpdateSetWeightImpl) then,
  ) = __$$UpdateSetWeightImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int index, int weight});
}

/// @nodoc
class __$$UpdateSetWeightImplCopyWithImpl<$Res>
    extends _$WorkoutStoryEventCopyWithImpl<$Res, _$UpdateSetWeightImpl>
    implements _$$UpdateSetWeightImplCopyWith<$Res> {
  __$$UpdateSetWeightImplCopyWithImpl(
    _$UpdateSetWeightImpl _value,
    $Res Function(_$UpdateSetWeightImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkoutStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? index = null, Object? weight = null}) {
    return _then(
      _$UpdateSetWeightImpl(
        null == index
            ? _value.index
            : index // ignore: cast_nullable_to_non_nullable
                  as int,
        null == weight
            ? _value.weight
            : weight // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$UpdateSetWeightImpl implements _UpdateSetWeight {
  const _$UpdateSetWeightImpl(this.index, this.weight);

  @override
  final int index;
  @override
  final int weight;

  @override
  String toString() {
    return 'WorkoutStoryEvent.updateSetWeight(index: $index, weight: $weight)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateSetWeightImpl &&
            (identical(other.index, index) || other.index == index) &&
            (identical(other.weight, weight) || other.weight == weight));
  }

  @override
  int get hashCode => Object.hash(runtimeType, index, weight);

  /// Create a copy of WorkoutStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateSetWeightImplCopyWith<_$UpdateSetWeightImpl> get copyWith =>
      __$$UpdateSetWeightImplCopyWithImpl<_$UpdateSetWeightImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(SubscriptionModel subscription)
    setStoriesSetsModels,
    required TResult Function(DayModel day) getTotalNumberOfSets,
    required TResult Function(bool isFinish) changeFinishStatus,
    required TResult Function(bool isPaused) changeStoryStatus,
    required TResult Function(int index, int weight) updateSetWeight,
  }) {
    return updateSetWeight(index, weight);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(SubscriptionModel subscription)? setStoriesSetsModels,
    TResult? Function(DayModel day)? getTotalNumberOfSets,
    TResult? Function(bool isFinish)? changeFinishStatus,
    TResult? Function(bool isPaused)? changeStoryStatus,
    TResult? Function(int index, int weight)? updateSetWeight,
  }) {
    return updateSetWeight?.call(index, weight);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(SubscriptionModel subscription)? setStoriesSetsModels,
    TResult Function(DayModel day)? getTotalNumberOfSets,
    TResult Function(bool isFinish)? changeFinishStatus,
    TResult Function(bool isPaused)? changeStoryStatus,
    TResult Function(int index, int weight)? updateSetWeight,
    required TResult orElse(),
  }) {
    if (updateSetWeight != null) {
      return updateSetWeight(index, weight);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetStoriesSetsModels value) setStoriesSetsModels,
    required TResult Function(_GetTotalNumberOfSets value) getTotalNumberOfSets,
    required TResult Function(_ChangeFinishStatus value) changeFinishStatus,
    required TResult Function(_ChangeStoryStatus value) changeStoryStatus,
    required TResult Function(_UpdateSetWeight value) updateSetWeight,
  }) {
    return updateSetWeight(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetStoriesSetsModels value)? setStoriesSetsModels,
    TResult? Function(_GetTotalNumberOfSets value)? getTotalNumberOfSets,
    TResult? Function(_ChangeFinishStatus value)? changeFinishStatus,
    TResult? Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult? Function(_UpdateSetWeight value)? updateSetWeight,
  }) {
    return updateSetWeight?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetStoriesSetsModels value)? setStoriesSetsModels,
    TResult Function(_GetTotalNumberOfSets value)? getTotalNumberOfSets,
    TResult Function(_ChangeFinishStatus value)? changeFinishStatus,
    TResult Function(_ChangeStoryStatus value)? changeStoryStatus,
    TResult Function(_UpdateSetWeight value)? updateSetWeight,
    required TResult orElse(),
  }) {
    if (updateSetWeight != null) {
      return updateSetWeight(this);
    }
    return orElse();
  }
}

abstract class _UpdateSetWeight implements WorkoutStoryEvent {
  const factory _UpdateSetWeight(int index, int weight) = _$UpdateSetWeightImpl;

  int get index;
  int get weight;

  /// Create a copy of WorkoutStoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateSetWeightImplCopyWith<_$UpdateSetWeightImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$WorkoutStoryState {
  List<SetModel> get stories => throw _privateConstructorUsedError;
  int? get totalNumberOfSets => throw _privateConstructorUsedError;
  bool get isFinish => throw _privateConstructorUsedError;
  bool get isPaused => throw _privateConstructorUsedError;

  /// Create a copy of WorkoutStoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkoutStoryStateCopyWith<WorkoutStoryState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutStoryStateCopyWith<$Res> {
  factory $WorkoutStoryStateCopyWith(
    WorkoutStoryState value,
    $Res Function(WorkoutStoryState) then,
  ) = _$WorkoutStoryStateCopyWithImpl<$Res, WorkoutStoryState>;
  @useResult
  $Res call({
    List<SetModel> stories,
    int? totalNumberOfSets,
    bool isFinish,
    bool isPaused,
  });
}

/// @nodoc
class _$WorkoutStoryStateCopyWithImpl<$Res, $Val extends WorkoutStoryState>
    implements $WorkoutStoryStateCopyWith<$Res> {
  _$WorkoutStoryStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutStoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stories = null,
    Object? totalNumberOfSets = freezed,
    Object? isFinish = null,
    Object? isPaused = null,
  }) {
    return _then(
      _value.copyWith(
        stories: null == stories
            ? _value.stories
            : stories // ignore: cast_nullable_to_non_nullable
                  as List<SetModel>,
        totalNumberOfSets: freezed == totalNumberOfSets
            ? _value.totalNumberOfSets
            : totalNumberOfSets // ignore: cast_nullable_to_non_nullable
                  as int?,
        isFinish: null == isFinish
            ? _value.isFinish
            : isFinish // ignore: cast_nullable_to_non_nullable
                  as bool,
        isPaused: null == isPaused
            ? _value.isPaused
            : isPaused // ignore: cast_nullable_to_non_nullable
                  as bool,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WorkoutStoryStateImplCopyWith<$Res>
    implements $WorkoutStoryStateCopyWith<$Res> {
  factory _$$WorkoutStoryStateImplCopyWith(
    _$WorkoutStoryStateImpl value,
    $Res Function(_$WorkoutStoryStateImpl) then,
  ) = __$$WorkoutStoryStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<SetModel> stories,
    int? totalNumberOfSets,
    bool isFinish,
    bool isPaused,
  });
}

/// @nodoc
class __$$WorkoutStoryStateImplCopyWithImpl<$Res>
    extends _$WorkoutStoryStateCopyWithImpl<$Res, _$WorkoutStoryStateImpl>
    implements _$$WorkoutStoryStateImplCopyWith<$Res> {
  __$$WorkoutStoryStateImplCopyWithImpl(
    _$WorkoutStoryStateImpl _value,
    $Res Function(_$WorkoutStoryStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkoutStoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stories = null,
    Object? totalNumberOfSets = freezed,
    Object? isFinish = null,
    Object? isPaused = null,
  }) {
    return _then(
      _$WorkoutStoryStateImpl(
        stories: null == stories
            ? _value._stories
            : stories // ignore: cast_nullable_to_non_nullable
                  as List<SetModel>,
        totalNumberOfSets: freezed == totalNumberOfSets
            ? _value.totalNumberOfSets
            : totalNumberOfSets // ignore: cast_nullable_to_non_nullable
                  as int?,
        isFinish: null == isFinish
            ? _value.isFinish
            : isFinish // ignore: cast_nullable_to_non_nullable
                  as bool,
        isPaused: null == isPaused
            ? _value.isPaused
            : isPaused // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$WorkoutStoryStateImpl implements _WorkoutStoryState {
  const _$WorkoutStoryStateImpl({
    List<SetModel> stories = const [],
    this.totalNumberOfSets,
    this.isFinish = false,
    this.isPaused = false,
  }) : _stories = stories;

  final List<SetModel> _stories;
  @override
  @JsonKey()
  List<SetModel> get stories {
    if (_stories is EqualUnmodifiableListView) return _stories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stories);
  }

  @override
  final int? totalNumberOfSets;
  @override
  @JsonKey()
  final bool isFinish;
  @override
  @JsonKey()
  final bool isPaused;

  @override
  String toString() {
    return 'WorkoutStoryState(stories: $stories, totalNumberOfSets: $totalNumberOfSets, isFinish: $isFinish, isPaused: $isPaused)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutStoryStateImpl &&
            const DeepCollectionEquality().equals(other._stories, _stories) &&
            (identical(other.totalNumberOfSets, totalNumberOfSets) ||
                other.totalNumberOfSets == totalNumberOfSets) &&
            (identical(other.isFinish, isFinish) ||
                other.isFinish == isFinish) &&
            (identical(other.isPaused, isPaused) ||
                other.isPaused == isPaused));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_stories),
    totalNumberOfSets,
    isFinish,
    isPaused,
  );

  /// Create a copy of WorkoutStoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutStoryStateImplCopyWith<_$WorkoutStoryStateImpl> get copyWith =>
      __$$WorkoutStoryStateImplCopyWithImpl<_$WorkoutStoryStateImpl>(
        this,
        _$identity,
      );
}

abstract class _WorkoutStoryState implements WorkoutStoryState {
  const factory _WorkoutStoryState({
    List<SetModel> stories,
    int? totalNumberOfSets,
    bool isFinish,
    bool isPaused,
  }) = _$WorkoutStoryStateImpl;

  @override
  List<SetModel> get stories;
  @override
  int? get totalNumberOfSets;
  @override
  bool get isFinish;
  @override
  bool get isPaused;

  /// Create a copy of WorkoutStoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkoutStoryStateImplCopyWith<_$WorkoutStoryStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
