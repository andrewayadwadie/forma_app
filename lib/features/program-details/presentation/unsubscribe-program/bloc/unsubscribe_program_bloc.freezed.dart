// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unsubscribe_program_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$UnsubscribeProgramEvent {
  String get id => throw _privateConstructorUsedError;
  bool get isGymVideo => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String id, bool isGymVideo) started,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String id, bool isGymVideo)? started,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String id, bool isGymVideo)? started,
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

  /// Create a copy of UnsubscribeProgramEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UnsubscribeProgramEventCopyWith<UnsubscribeProgramEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UnsubscribeProgramEventCopyWith<$Res> {
  factory $UnsubscribeProgramEventCopyWith(
    UnsubscribeProgramEvent value,
    $Res Function(UnsubscribeProgramEvent) then,
  ) = _$UnsubscribeProgramEventCopyWithImpl<$Res, UnsubscribeProgramEvent>;
  @useResult
  $Res call({String id, bool isGymVideo});
}

/// @nodoc
class _$UnsubscribeProgramEventCopyWithImpl<
  $Res,
  $Val extends UnsubscribeProgramEvent
>
    implements $UnsubscribeProgramEventCopyWith<$Res> {
  _$UnsubscribeProgramEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UnsubscribeProgramEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? isGymVideo = null}) {
    return _then(
      _value.copyWith(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        isGymVideo: null == isGymVideo
            ? _value.isGymVideo
            : isGymVideo // ignore: cast_nullable_to_non_nullable
                  as bool,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res>
    implements $UnsubscribeProgramEventCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
    _$StartedImpl value,
    $Res Function(_$StartedImpl) then,
  ) = __$$StartedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, bool isGymVideo});
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$UnsubscribeProgramEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
    _$StartedImpl _value,
    $Res Function(_$StartedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UnsubscribeProgramEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? isGymVideo = null}) {
    return _then(
      _$StartedImpl(
        null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        null == isGymVideo
            ? _value.isGymVideo
            : isGymVideo // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl(this.id, this.isGymVideo);

  @override
  final String id;
  @override
  final bool isGymVideo;

  @override
  String toString() {
    return 'UnsubscribeProgramEvent.started(id: $id, isGymVideo: $isGymVideo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StartedImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.isGymVideo, isGymVideo) ||
                other.isGymVideo == isGymVideo));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, isGymVideo);

  /// Create a copy of UnsubscribeProgramEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StartedImplCopyWith<_$StartedImpl> get copyWith =>
      __$$StartedImplCopyWithImpl<_$StartedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String id, bool isGymVideo) started,
  }) {
    return started(id, isGymVideo);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String id, bool isGymVideo)? started,
  }) {
    return started?.call(id, isGymVideo);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String id, bool isGymVideo)? started,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(id, isGymVideo);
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

abstract class _Started implements UnsubscribeProgramEvent {
  const factory _Started(String id, bool isGymVideo) = _$StartedImpl;

  @override
  String get id;
  @override
  bool get isGymVideo;

  /// Create a copy of UnsubscribeProgramEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StartedImplCopyWith<_$StartedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$UnsubscribeProgramState {
  RequestState get requestState => throw _privateConstructorUsedError;
  ProgramModel? get programDetails => throw _privateConstructorUsedError;
  bool get gymVideo => throw _privateConstructorUsedError;
  String? get errorMsg => throw _privateConstructorUsedError;

  /// Create a copy of UnsubscribeProgramState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UnsubscribeProgramStateCopyWith<UnsubscribeProgramState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UnsubscribeProgramStateCopyWith<$Res> {
  factory $UnsubscribeProgramStateCopyWith(
    UnsubscribeProgramState value,
    $Res Function(UnsubscribeProgramState) then,
  ) = _$UnsubscribeProgramStateCopyWithImpl<$Res, UnsubscribeProgramState>;
  @useResult
  $Res call({
    RequestState requestState,
    ProgramModel? programDetails,
    bool gymVideo,
    String? errorMsg,
  });

  $ProgramModelCopyWith<$Res>? get programDetails;
}

/// @nodoc
class _$UnsubscribeProgramStateCopyWithImpl<
  $Res,
  $Val extends UnsubscribeProgramState
>
    implements $UnsubscribeProgramStateCopyWith<$Res> {
  _$UnsubscribeProgramStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UnsubscribeProgramState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? programDetails = freezed,
    Object? gymVideo = null,
    Object? errorMsg = freezed,
  }) {
    return _then(
      _value.copyWith(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        programDetails: freezed == programDetails
            ? _value.programDetails
            : programDetails // ignore: cast_nullable_to_non_nullable
                  as ProgramModel?,
        gymVideo: null == gymVideo
            ? _value.gymVideo
            : gymVideo // ignore: cast_nullable_to_non_nullable
                  as bool,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
      ) as $Val,
    );
  }

  /// Create a copy of UnsubscribeProgramState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProgramModelCopyWith<$Res>? get programDetails {
    if (_value.programDetails == null) {
      return null;
    }

    return $ProgramModelCopyWith<$Res>(_value.programDetails!, (value) {
      return _then(_value.copyWith(programDetails: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UnsubscribeProgramStateImplCopyWith<$Res>
    implements $UnsubscribeProgramStateCopyWith<$Res> {
  factory _$$UnsubscribeProgramStateImplCopyWith(
    _$UnsubscribeProgramStateImpl value,
    $Res Function(_$UnsubscribeProgramStateImpl) then,
  ) = __$$UnsubscribeProgramStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestState requestState,
    ProgramModel? programDetails,
    bool gymVideo,
    String? errorMsg,
  });

  @override
  $ProgramModelCopyWith<$Res>? get programDetails;
}

/// @nodoc
class __$$UnsubscribeProgramStateImplCopyWithImpl<$Res>
    extends
        _$UnsubscribeProgramStateCopyWithImpl<
          $Res,
          _$UnsubscribeProgramStateImpl
        >
    implements _$$UnsubscribeProgramStateImplCopyWith<$Res> {
  __$$UnsubscribeProgramStateImplCopyWithImpl(
    _$UnsubscribeProgramStateImpl _value,
    $Res Function(_$UnsubscribeProgramStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UnsubscribeProgramState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? programDetails = freezed,
    Object? gymVideo = null,
    Object? errorMsg = freezed,
  }) {
    return _then(
      _$UnsubscribeProgramStateImpl(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        programDetails: freezed == programDetails
            ? _value.programDetails
            : programDetails // ignore: cast_nullable_to_non_nullable
                  as ProgramModel?,
        gymVideo: null == gymVideo
            ? _value.gymVideo
            : gymVideo // ignore: cast_nullable_to_non_nullable
                  as bool,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$UnsubscribeProgramStateImpl implements _UnsubscribeProgramState {
  const _$UnsubscribeProgramStateImpl({
    this.requestState = RequestState.init,
    this.programDetails,
    this.gymVideo = true,
    this.errorMsg,
  });

  @override
  @JsonKey()
  final RequestState requestState;
  @override
  final ProgramModel? programDetails;
  @override
  @JsonKey()
  final bool gymVideo;
  @override
  final String? errorMsg;

  @override
  String toString() {
    return 'UnsubscribeProgramState(requestState: $requestState, programDetails: $programDetails, gymVideo: $gymVideo, errorMsg: $errorMsg)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnsubscribeProgramStateImpl &&
            (identical(other.requestState, requestState) ||
                other.requestState == requestState) &&
            (identical(other.programDetails, programDetails) ||
                other.programDetails == programDetails) &&
            (identical(other.gymVideo, gymVideo) ||
                other.gymVideo == gymVideo) &&
            (identical(other.errorMsg, errorMsg) ||
                other.errorMsg == errorMsg));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    requestState,
    programDetails,
    gymVideo,
    errorMsg,
  );

  /// Create a copy of UnsubscribeProgramState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnsubscribeProgramStateImplCopyWith<_$UnsubscribeProgramStateImpl>
  get copyWith =>
      __$$UnsubscribeProgramStateImplCopyWithImpl<
        _$UnsubscribeProgramStateImpl
      >(this, _$identity);
}

abstract class _UnsubscribeProgramState implements UnsubscribeProgramState {
  const factory _UnsubscribeProgramState({
    RequestState requestState,
    ProgramModel? programDetails,
    bool gymVideo,
    String? errorMsg,
  }) = _$UnsubscribeProgramStateImpl;

  @override
  RequestState get requestState;
  @override
  ProgramModel? get programDetails;
  @override
  bool get gymVideo;
  @override
  String? get errorMsg;

  /// Create a copy of UnsubscribeProgramState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnsubscribeProgramStateImplCopyWith<_$UnsubscribeProgramStateImpl>
  get copyWith => throw _privateConstructorUsedError;
}
