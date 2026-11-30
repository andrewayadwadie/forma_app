// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calcultor_steps_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$CalcultorStepsEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(CalcultorFieldsEnum field, dynamic value)
    updateField,
    required TResult Function() submit,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(CalcultorFieldsEnum field, dynamic value)? updateField,
    TResult? Function()? submit,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(CalcultorFieldsEnum field, dynamic value)? updateField,
    TResult Function()? submit,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_UpdateField value) updateField,
    required TResult Function(_Submit value) submit,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateField value)? updateField,
    TResult? Function(_Submit value)? submit,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateField value)? updateField,
    TResult Function(_Submit value)? submit,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CalcultorStepsEventCopyWith<$Res> {
  factory $CalcultorStepsEventCopyWith(
    CalcultorStepsEvent value,
    $Res Function(CalcultorStepsEvent) then,
  ) = _$CalcultorStepsEventCopyWithImpl<$Res, CalcultorStepsEvent>;
}

/// @nodoc
class _$CalcultorStepsEventCopyWithImpl<$Res, $Val extends CalcultorStepsEvent>
    implements $CalcultorStepsEventCopyWith<$Res> {
  _$CalcultorStepsEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CalcultorStepsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
    _$StartedImpl value,
    $Res Function(_$StartedImpl) then,
  ) = __$$StartedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$CalcultorStepsEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
    _$StartedImpl _value,
    $Res Function(_$StartedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CalcultorStepsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'CalcultorStepsEvent.started()';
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
    required TResult Function(CalcultorFieldsEnum field, dynamic value)
    updateField,
    required TResult Function() submit,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(CalcultorFieldsEnum field, dynamic value)? updateField,
    TResult? Function()? submit,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(CalcultorFieldsEnum field, dynamic value)? updateField,
    TResult Function()? submit,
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
    required TResult Function(_UpdateField value) updateField,
    required TResult Function(_Submit value) submit,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateField value)? updateField,
    TResult? Function(_Submit value)? submit,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateField value)? updateField,
    TResult Function(_Submit value)? submit,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements CalcultorStepsEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
abstract class _$$UpdateFieldImplCopyWith<$Res> {
  factory _$$UpdateFieldImplCopyWith(
    _$UpdateFieldImpl value,
    $Res Function(_$UpdateFieldImpl) then,
  ) = __$$UpdateFieldImplCopyWithImpl<$Res>;
  @useResult
  $Res call({CalcultorFieldsEnum field, dynamic value});
}

/// @nodoc
class __$$UpdateFieldImplCopyWithImpl<$Res>
    extends _$CalcultorStepsEventCopyWithImpl<$Res, _$UpdateFieldImpl>
    implements _$$UpdateFieldImplCopyWith<$Res> {
  __$$UpdateFieldImplCopyWithImpl(
    _$UpdateFieldImpl _value,
    $Res Function(_$UpdateFieldImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CalcultorStepsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? field = null, Object? value = freezed}) {
    return _then(
      _$UpdateFieldImpl(
        null == field
            ? _value.field
            : field // ignore: cast_nullable_to_non_nullable
                  as CalcultorFieldsEnum,
        freezed == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as dynamic,
      ),
    );
  }
}

/// @nodoc

class _$UpdateFieldImpl implements _UpdateField {
  const _$UpdateFieldImpl(this.field, this.value);

  @override
  final CalcultorFieldsEnum field;
  @override
  final dynamic value;

  @override
  String toString() {
    return 'CalcultorStepsEvent.updateField(field: $field, value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateFieldImpl &&
            (identical(other.field, field) || other.field == field) &&
            const DeepCollectionEquality().equals(other.value, value));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    field,
    const DeepCollectionEquality().hash(value),
  );

  /// Create a copy of CalcultorStepsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateFieldImplCopyWith<_$UpdateFieldImpl> get copyWith =>
      __$$UpdateFieldImplCopyWithImpl<_$UpdateFieldImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(CalcultorFieldsEnum field, dynamic value)
    updateField,
    required TResult Function() submit,
  }) {
    return updateField(field, value);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(CalcultorFieldsEnum field, dynamic value)? updateField,
    TResult? Function()? submit,
  }) {
    return updateField?.call(field, value);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(CalcultorFieldsEnum field, dynamic value)? updateField,
    TResult Function()? submit,
    required TResult orElse(),
  }) {
    if (updateField != null) {
      return updateField(field, value);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_UpdateField value) updateField,
    required TResult Function(_Submit value) submit,
  }) {
    return updateField(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateField value)? updateField,
    TResult? Function(_Submit value)? submit,
  }) {
    return updateField?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateField value)? updateField,
    TResult Function(_Submit value)? submit,
    required TResult orElse(),
  }) {
    if (updateField != null) {
      return updateField(this);
    }
    return orElse();
  }
}

abstract class _UpdateField implements CalcultorStepsEvent {
  const factory _UpdateField(CalcultorFieldsEnum field, dynamic value) =
      _$UpdateFieldImpl;

  CalcultorFieldsEnum get field;
  dynamic get value;

  /// Create a copy of CalcultorStepsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateFieldImplCopyWith<_$UpdateFieldImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SubmitImplCopyWith<$Res> {
  factory _$$SubmitImplCopyWith(
    _$SubmitImpl value,
    $Res Function(_$SubmitImpl) then,
  ) = __$$SubmitImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SubmitImplCopyWithImpl<$Res>
    extends _$CalcultorStepsEventCopyWithImpl<$Res, _$SubmitImpl>
    implements _$$SubmitImplCopyWith<$Res> {
  __$$SubmitImplCopyWithImpl(
    _$SubmitImpl _value,
    $Res Function(_$SubmitImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CalcultorStepsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SubmitImpl implements _Submit {
  const _$SubmitImpl();

  @override
  String toString() {
    return 'CalcultorStepsEvent.submit()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SubmitImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(CalcultorFieldsEnum field, dynamic value)
    updateField,
    required TResult Function() submit,
  }) {
    return submit();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(CalcultorFieldsEnum field, dynamic value)? updateField,
    TResult? Function()? submit,
  }) {
    return submit?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(CalcultorFieldsEnum field, dynamic value)? updateField,
    TResult Function()? submit,
    required TResult orElse(),
  }) {
    if (submit != null) {
      return submit();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_UpdateField value) updateField,
    required TResult Function(_Submit value) submit,
  }) {
    return submit(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateField value)? updateField,
    TResult? Function(_Submit value)? submit,
  }) {
    return submit?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateField value)? updateField,
    TResult Function(_Submit value)? submit,
    required TResult orElse(),
  }) {
    if (submit != null) {
      return submit(this);
    }
    return orElse();
  }
}

abstract class _Submit implements CalcultorStepsEvent {
  const factory _Submit() = _$SubmitImpl;
}

/// @nodoc
mixin _$CalcultorStepsState {
  RequestState get requestState => throw _privateConstructorUsedError;
  int get age => throw _privateConstructorUsedError;
  int get weight => throw _privateConstructorUsedError;
  int get height => throw _privateConstructorUsedError;
  ActivityLevelsEnum get activityLevels => throw _privateConstructorUsedError;
  GoalEnum get goal => throw _privateConstructorUsedError;
  TdeeModel? get resultModel => throw _privateConstructorUsedError;
  String? get errorMsg => throw _privateConstructorUsedError;

  /// Create a copy of CalcultorStepsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CalcultorStepsStateCopyWith<CalcultorStepsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CalcultorStepsStateCopyWith<$Res> {
  factory $CalcultorStepsStateCopyWith(
    CalcultorStepsState value,
    $Res Function(CalcultorStepsState) then,
  ) = _$CalcultorStepsStateCopyWithImpl<$Res, CalcultorStepsState>;
  @useResult
  $Res call({
    RequestState requestState,
    int age,
    int weight,
    int height,
    ActivityLevelsEnum activityLevels,
    GoalEnum goal,
    TdeeModel? resultModel,
    String? errorMsg,
  });

  $TdeeModelCopyWith<$Res>? get resultModel;
}

/// @nodoc
class _$CalcultorStepsStateCopyWithImpl<$Res, $Val extends CalcultorStepsState>
    implements $CalcultorStepsStateCopyWith<$Res> {
  _$CalcultorStepsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CalcultorStepsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? age = null,
    Object? weight = null,
    Object? height = null,
    Object? activityLevels = null,
    Object? goal = null,
    Object? resultModel = freezed,
    Object? errorMsg = freezed,
  }) {
    return _then(
      _value.copyWith(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        age: null == age
            ? _value.age
            : age // ignore: cast_nullable_to_non_nullable
                  as int,
        weight: null == weight
            ? _value.weight
            : weight // ignore: cast_nullable_to_non_nullable
                  as int,
        height: null == height
            ? _value.height
            : height // ignore: cast_nullable_to_non_nullable
                  as int,
        activityLevels: null == activityLevels
            ? _value.activityLevels
            : activityLevels // ignore: cast_nullable_to_non_nullable
                  as ActivityLevelsEnum,
        goal: null == goal
            ? _value.goal
            : goal // ignore: cast_nullable_to_non_nullable
                  as GoalEnum,
        resultModel: freezed == resultModel
            ? _value.resultModel
            : resultModel // ignore: cast_nullable_to_non_nullable
                  as TdeeModel?,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
      ) as $Val,
    );
  }

  /// Create a copy of CalcultorStepsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TdeeModelCopyWith<$Res>? get resultModel {
    if (_value.resultModel == null) {
      return null;
    }

    return $TdeeModelCopyWith<$Res>(_value.resultModel!, (value) {
      return _then(_value.copyWith(resultModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CalcultorStepsStateImplCopyWith<$Res>
    implements $CalcultorStepsStateCopyWith<$Res> {
  factory _$$CalcultorStepsStateImplCopyWith(
    _$CalcultorStepsStateImpl value,
    $Res Function(_$CalcultorStepsStateImpl) then,
  ) = __$$CalcultorStepsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestState requestState,
    int age,
    int weight,
    int height,
    ActivityLevelsEnum activityLevels,
    GoalEnum goal,
    TdeeModel? resultModel,
    String? errorMsg,
  });

  @override
  $TdeeModelCopyWith<$Res>? get resultModel;
}

/// @nodoc
class __$$CalcultorStepsStateImplCopyWithImpl<$Res>
    extends _$CalcultorStepsStateCopyWithImpl<$Res, _$CalcultorStepsStateImpl>
    implements _$$CalcultorStepsStateImplCopyWith<$Res> {
  __$$CalcultorStepsStateImplCopyWithImpl(
    _$CalcultorStepsStateImpl _value,
    $Res Function(_$CalcultorStepsStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CalcultorStepsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? age = null,
    Object? weight = null,
    Object? height = null,
    Object? activityLevels = null,
    Object? goal = null,
    Object? resultModel = freezed,
    Object? errorMsg = freezed,
  }) {
    return _then(
      _$CalcultorStepsStateImpl(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        age: null == age
            ? _value.age
            : age // ignore: cast_nullable_to_non_nullable
                  as int,
        weight: null == weight
            ? _value.weight
            : weight // ignore: cast_nullable_to_non_nullable
                  as int,
        height: null == height
            ? _value.height
            : height // ignore: cast_nullable_to_non_nullable
                  as int,
        activityLevels: null == activityLevels
            ? _value.activityLevels
            : activityLevels // ignore: cast_nullable_to_non_nullable
                  as ActivityLevelsEnum,
        goal: null == goal
            ? _value.goal
            : goal // ignore: cast_nullable_to_non_nullable
                  as GoalEnum,
        resultModel: freezed == resultModel
            ? _value.resultModel
            : resultModel // ignore: cast_nullable_to_non_nullable
                  as TdeeModel?,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$CalcultorStepsStateImpl implements _CalcultorStepsState {
  const _$CalcultorStepsStateImpl({
    this.requestState = RequestState.init,
    this.age = 18,
    this.weight = 128,
    this.height = 175,
    this.activityLevels = ActivityLevelsEnum.light,
    this.goal = GoalEnum.fattLoss,
    this.resultModel,
    this.errorMsg,
  });

  @override
  @JsonKey()
  final RequestState requestState;
  @override
  @JsonKey()
  final int age;
  @override
  @JsonKey()
  final int weight;
  @override
  @JsonKey()
  final int height;
  @override
  @JsonKey()
  final ActivityLevelsEnum activityLevels;
  @override
  @JsonKey()
  final GoalEnum goal;
  @override
  final TdeeModel? resultModel;
  @override
  final String? errorMsg;

  @override
  String toString() {
    return 'CalcultorStepsState(requestState: $requestState, age: $age, weight: $weight, height: $height, activityLevels: $activityLevels, goal: $goal, resultModel: $resultModel, errorMsg: $errorMsg)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CalcultorStepsStateImpl &&
            (identical(other.requestState, requestState) ||
                other.requestState == requestState) &&
            (identical(other.age, age) || other.age == age) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.activityLevels, activityLevels) ||
                other.activityLevels == activityLevels) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.resultModel, resultModel) ||
                other.resultModel == resultModel) &&
            (identical(other.errorMsg, errorMsg) ||
                other.errorMsg == errorMsg));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    requestState,
    age,
    weight,
    height,
    activityLevels,
    goal,
    resultModel,
    errorMsg,
  );

  /// Create a copy of CalcultorStepsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CalcultorStepsStateImplCopyWith<_$CalcultorStepsStateImpl> get copyWith =>
      __$$CalcultorStepsStateImplCopyWithImpl<_$CalcultorStepsStateImpl>(
        this,
        _$identity,
      );
}

abstract class _CalcultorStepsState implements CalcultorStepsState {
  const factory _CalcultorStepsState({
    RequestState requestState,
    int age,
    int weight,
    int height,
    ActivityLevelsEnum activityLevels,
    GoalEnum goal,
    TdeeModel? resultModel,
    String? errorMsg,
  }) = _$CalcultorStepsStateImpl;

  @override
  RequestState get requestState;
  @override
  int get age;
  @override
  int get weight;
  @override
  int get height;
  @override
  ActivityLevelsEnum get activityLevels;
  @override
  GoalEnum get goal;
  @override
  TdeeModel? get resultModel;
  @override
  String? get errorMsg;

  /// Create a copy of CalcultorStepsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CalcultorStepsStateImplCopyWith<_$CalcultorStepsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
