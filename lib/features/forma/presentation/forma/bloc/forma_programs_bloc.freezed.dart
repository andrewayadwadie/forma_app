// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'forma_programs_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$FormaProgramsEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FormaProgramsEventCopyWith<$Res> {
  factory $FormaProgramsEventCopyWith(
    FormaProgramsEvent value,
    $Res Function(FormaProgramsEvent) then,
  ) = _$FormaProgramsEventCopyWithImpl<$Res, FormaProgramsEvent>;
}

/// @nodoc
class _$FormaProgramsEventCopyWithImpl<$Res, $Val extends FormaProgramsEvent>
    implements $FormaProgramsEventCopyWith<$Res> {
  _$FormaProgramsEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FormaProgramsEvent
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
    extends _$FormaProgramsEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
    _$StartedImpl _value,
    $Res Function(_$StartedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FormaProgramsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'FormaProgramsEvent.started()';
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
  TResult when<TResult extends Object?>({required TResult Function() started}) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({TResult? Function()? started}) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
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
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements FormaProgramsEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
mixin _$FormaProgramsState {
  RequestState get requestState => throw _privateConstructorUsedError;
  List<ProgramModel> get programs => throw _privateConstructorUsedError;
  String? get errorMsg => throw _privateConstructorUsedError;

  /// Create a copy of FormaProgramsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FormaProgramsStateCopyWith<FormaProgramsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FormaProgramsStateCopyWith<$Res> {
  factory $FormaProgramsStateCopyWith(
    FormaProgramsState value,
    $Res Function(FormaProgramsState) then,
  ) = _$FormaProgramsStateCopyWithImpl<$Res, FormaProgramsState>;
  @useResult
  $Res call({
    RequestState requestState,
    List<ProgramModel> programs,
    String? errorMsg,
  });
}

/// @nodoc
class _$FormaProgramsStateCopyWithImpl<$Res, $Val extends FormaProgramsState>
    implements $FormaProgramsStateCopyWith<$Res> {
  _$FormaProgramsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FormaProgramsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? programs = null,
    Object? errorMsg = freezed,
  }) {
    return _then(
      _value.copyWith(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        programs: null == programs
            ? _value.programs
            : programs // ignore: cast_nullable_to_non_nullable
                  as List<ProgramModel>,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FormaProgramsStateImplCopyWith<$Res>
    implements $FormaProgramsStateCopyWith<$Res> {
  factory _$$FormaProgramsStateImplCopyWith(
    _$FormaProgramsStateImpl value,
    $Res Function(_$FormaProgramsStateImpl) then,
  ) = __$$FormaProgramsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestState requestState,
    List<ProgramModel> programs,
    String? errorMsg,
  });
}

/// @nodoc
class __$$FormaProgramsStateImplCopyWithImpl<$Res>
    extends _$FormaProgramsStateCopyWithImpl<$Res, _$FormaProgramsStateImpl>
    implements _$$FormaProgramsStateImplCopyWith<$Res> {
  __$$FormaProgramsStateImplCopyWithImpl(
    _$FormaProgramsStateImpl _value,
    $Res Function(_$FormaProgramsStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FormaProgramsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? programs = null,
    Object? errorMsg = freezed,
  }) {
    return _then(
      _$FormaProgramsStateImpl(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        programs: null == programs
            ? _value._programs
            : programs // ignore: cast_nullable_to_non_nullable
                  as List<ProgramModel>,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$FormaProgramsStateImpl implements _FormaProgramsState {
  const _$FormaProgramsStateImpl({
    this.requestState = RequestState.init,
    List<ProgramModel> programs = const [],
    this.errorMsg,
  }) : _programs = programs;

  @override
  @JsonKey()
  final RequestState requestState;
  final List<ProgramModel> _programs;
  @override
  @JsonKey()
  List<ProgramModel> get programs {
    if (_programs is EqualUnmodifiableListView) return _programs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_programs);
  }

  @override
  final String? errorMsg;

  @override
  String toString() {
    return 'FormaProgramsState(requestState: $requestState, programs: $programs, errorMsg: $errorMsg)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FormaProgramsStateImpl &&
            (identical(other.requestState, requestState) ||
                other.requestState == requestState) &&
            const DeepCollectionEquality().equals(other._programs, _programs) &&
            (identical(other.errorMsg, errorMsg) ||
                other.errorMsg == errorMsg));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    requestState,
    const DeepCollectionEquality().hash(_programs),
    errorMsg,
  );

  /// Create a copy of FormaProgramsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FormaProgramsStateImplCopyWith<_$FormaProgramsStateImpl> get copyWith =>
      __$$FormaProgramsStateImplCopyWithImpl<_$FormaProgramsStateImpl>(
        this,
        _$identity,
      );
}

abstract class _FormaProgramsState implements FormaProgramsState {
  const factory _FormaProgramsState({
    RequestState requestState,
    List<ProgramModel> programs,
    String? errorMsg,
  }) = _$FormaProgramsStateImpl;

  @override
  RequestState get requestState;
  @override
  List<ProgramModel> get programs;
  @override
  String? get errorMsg;

  /// Create a copy of FormaProgramsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FormaProgramsStateImplCopyWith<_$FormaProgramsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
