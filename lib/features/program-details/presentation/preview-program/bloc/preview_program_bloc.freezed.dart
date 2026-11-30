// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'preview_program_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$PreviewProgramEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String id, bool isGymVideo) started,
    required TResult Function(int newIndex) toggleIndex,
    required TResult Function(int newIndex) toggleWeekIndex,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String id, bool isGymVideo)? started,
    TResult? Function(int newIndex)? toggleIndex,
    TResult? Function(int newIndex)? toggleWeekIndex,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String id, bool isGymVideo)? started,
    TResult Function(int newIndex)? toggleIndex,
    TResult Function(int newIndex)? toggleWeekIndex,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_ToggleIndex value) toggleIndex,
    required TResult Function(_ToggleWeekIndex value) toggleWeekIndex,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_ToggleIndex value)? toggleIndex,
    TResult? Function(_ToggleWeekIndex value)? toggleWeekIndex,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_ToggleIndex value)? toggleIndex,
    TResult Function(_ToggleWeekIndex value)? toggleWeekIndex,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PreviewProgramEventCopyWith<$Res> {
  factory $PreviewProgramEventCopyWith(
    PreviewProgramEvent value,
    $Res Function(PreviewProgramEvent) then,
  ) = _$PreviewProgramEventCopyWithImpl<$Res, PreviewProgramEvent>;
}

/// @nodoc
class _$PreviewProgramEventCopyWithImpl<$Res, $Val extends PreviewProgramEvent>
    implements $PreviewProgramEventCopyWith<$Res> {
  _$PreviewProgramEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PreviewProgramEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
    _$StartedImpl value,
    $Res Function(_$StartedImpl) then,
  ) = __$$StartedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id, bool isGymVideo});
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$PreviewProgramEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
    _$StartedImpl _value,
    $Res Function(_$StartedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PreviewProgramEvent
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
    return 'PreviewProgramEvent.started(id: $id, isGymVideo: $isGymVideo)';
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

  /// Create a copy of PreviewProgramEvent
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
    required TResult Function(int newIndex) toggleIndex,
    required TResult Function(int newIndex) toggleWeekIndex,
  }) {
    return started(id, isGymVideo);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String id, bool isGymVideo)? started,
    TResult? Function(int newIndex)? toggleIndex,
    TResult? Function(int newIndex)? toggleWeekIndex,
  }) {
    return started?.call(id, isGymVideo);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String id, bool isGymVideo)? started,
    TResult Function(int newIndex)? toggleIndex,
    TResult Function(int newIndex)? toggleWeekIndex,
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
    required TResult Function(_ToggleIndex value) toggleIndex,
    required TResult Function(_ToggleWeekIndex value) toggleWeekIndex,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_ToggleIndex value)? toggleIndex,
    TResult? Function(_ToggleWeekIndex value)? toggleWeekIndex,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_ToggleIndex value)? toggleIndex,
    TResult Function(_ToggleWeekIndex value)? toggleWeekIndex,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements PreviewProgramEvent {
  const factory _Started(String id, bool isGymVideo) = _$StartedImpl;

  String get id;
  bool get isGymVideo;

  /// Create a copy of PreviewProgramEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StartedImplCopyWith<_$StartedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ToggleIndexImplCopyWith<$Res> {
  factory _$$ToggleIndexImplCopyWith(
    _$ToggleIndexImpl value,
    $Res Function(_$ToggleIndexImpl) then,
  ) = __$$ToggleIndexImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int newIndex});
}

/// @nodoc
class __$$ToggleIndexImplCopyWithImpl<$Res>
    extends _$PreviewProgramEventCopyWithImpl<$Res, _$ToggleIndexImpl>
    implements _$$ToggleIndexImplCopyWith<$Res> {
  __$$ToggleIndexImplCopyWithImpl(
    _$ToggleIndexImpl _value,
    $Res Function(_$ToggleIndexImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PreviewProgramEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? newIndex = null}) {
    return _then(
      _$ToggleIndexImpl(
        null == newIndex
            ? _value.newIndex
            : newIndex // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$ToggleIndexImpl implements _ToggleIndex {
  const _$ToggleIndexImpl(this.newIndex);

  @override
  final int newIndex;

  @override
  String toString() {
    return 'PreviewProgramEvent.toggleIndex(newIndex: $newIndex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToggleIndexImpl &&
            (identical(other.newIndex, newIndex) ||
                other.newIndex == newIndex));
  }

  @override
  int get hashCode => Object.hash(runtimeType, newIndex);

  /// Create a copy of PreviewProgramEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ToggleIndexImplCopyWith<_$ToggleIndexImpl> get copyWith =>
      __$$ToggleIndexImplCopyWithImpl<_$ToggleIndexImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String id, bool isGymVideo) started,
    required TResult Function(int newIndex) toggleIndex,
    required TResult Function(int newIndex) toggleWeekIndex,
  }) {
    return toggleIndex(newIndex);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String id, bool isGymVideo)? started,
    TResult? Function(int newIndex)? toggleIndex,
    TResult? Function(int newIndex)? toggleWeekIndex,
  }) {
    return toggleIndex?.call(newIndex);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String id, bool isGymVideo)? started,
    TResult Function(int newIndex)? toggleIndex,
    TResult Function(int newIndex)? toggleWeekIndex,
    required TResult orElse(),
  }) {
    if (toggleIndex != null) {
      return toggleIndex(newIndex);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_ToggleIndex value) toggleIndex,
    required TResult Function(_ToggleWeekIndex value) toggleWeekIndex,
  }) {
    return toggleIndex(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_ToggleIndex value)? toggleIndex,
    TResult? Function(_ToggleWeekIndex value)? toggleWeekIndex,
  }) {
    return toggleIndex?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_ToggleIndex value)? toggleIndex,
    TResult Function(_ToggleWeekIndex value)? toggleWeekIndex,
    required TResult orElse(),
  }) {
    if (toggleIndex != null) {
      return toggleIndex(this);
    }
    return orElse();
  }
}

abstract class _ToggleIndex implements PreviewProgramEvent {
  const factory _ToggleIndex(int newIndex) = _$ToggleIndexImpl;

  int get newIndex;

  /// Create a copy of PreviewProgramEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ToggleIndexImplCopyWith<_$ToggleIndexImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ToggleWeekIndexImplCopyWith<$Res> {
  factory _$$ToggleWeekIndexImplCopyWith(
    _$ToggleWeekIndexImpl value,
    $Res Function(_$ToggleWeekIndexImpl) then,
  ) = __$$ToggleWeekIndexImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int newIndex});
}

/// @nodoc
class __$$ToggleWeekIndexImplCopyWithImpl<$Res>
    extends _$PreviewProgramEventCopyWithImpl<$Res, _$ToggleWeekIndexImpl>
    implements _$$ToggleWeekIndexImplCopyWith<$Res> {
  __$$ToggleWeekIndexImplCopyWithImpl(
    _$ToggleWeekIndexImpl _value,
    $Res Function(_$ToggleWeekIndexImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PreviewProgramEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? newIndex = null}) {
    return _then(
      _$ToggleWeekIndexImpl(
        null == newIndex
            ? _value.newIndex
            : newIndex // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$ToggleWeekIndexImpl implements _ToggleWeekIndex {
  const _$ToggleWeekIndexImpl(this.newIndex);

  @override
  final int newIndex;

  @override
  String toString() {
    return 'PreviewProgramEvent.toggleWeekIndex(newIndex: $newIndex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToggleWeekIndexImpl &&
            (identical(other.newIndex, newIndex) ||
                other.newIndex == newIndex));
  }

  @override
  int get hashCode => Object.hash(runtimeType, newIndex);

  /// Create a copy of PreviewProgramEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ToggleWeekIndexImplCopyWith<_$ToggleWeekIndexImpl> get copyWith =>
      __$$ToggleWeekIndexImplCopyWithImpl<_$ToggleWeekIndexImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String id, bool isGymVideo) started,
    required TResult Function(int newIndex) toggleIndex,
    required TResult Function(int newIndex) toggleWeekIndex,
  }) {
    return toggleWeekIndex(newIndex);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String id, bool isGymVideo)? started,
    TResult? Function(int newIndex)? toggleIndex,
    TResult? Function(int newIndex)? toggleWeekIndex,
  }) {
    return toggleWeekIndex?.call(newIndex);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String id, bool isGymVideo)? started,
    TResult Function(int newIndex)? toggleIndex,
    TResult Function(int newIndex)? toggleWeekIndex,
    required TResult orElse(),
  }) {
    if (toggleWeekIndex != null) {
      return toggleWeekIndex(newIndex);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_ToggleIndex value) toggleIndex,
    required TResult Function(_ToggleWeekIndex value) toggleWeekIndex,
  }) {
    return toggleWeekIndex(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_ToggleIndex value)? toggleIndex,
    TResult? Function(_ToggleWeekIndex value)? toggleWeekIndex,
  }) {
    return toggleWeekIndex?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_ToggleIndex value)? toggleIndex,
    TResult Function(_ToggleWeekIndex value)? toggleWeekIndex,
    required TResult orElse(),
  }) {
    if (toggleWeekIndex != null) {
      return toggleWeekIndex(this);
    }
    return orElse();
  }
}

abstract class _ToggleWeekIndex implements PreviewProgramEvent {
  const factory _ToggleWeekIndex(int newIndex) = _$ToggleWeekIndexImpl;

  int get newIndex;

  /// Create a copy of PreviewProgramEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ToggleWeekIndexImplCopyWith<_$ToggleWeekIndexImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PreviewProgramState {
  RequestState get requestState => throw _privateConstructorUsedError;
  ProgramModel? get program => throw _privateConstructorUsedError;
  int get activeIndex => throw _privateConstructorUsedError;
  String? get errorMsg => throw _privateConstructorUsedError;
  List<String> get weeks => throw _privateConstructorUsedError;
  int get selectedWeekIndex => throw _privateConstructorUsedError;
  bool get gymVideo => throw _privateConstructorUsedError;

  /// Create a copy of PreviewProgramState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PreviewProgramStateCopyWith<PreviewProgramState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PreviewProgramStateCopyWith<$Res> {
  factory $PreviewProgramStateCopyWith(
    PreviewProgramState value,
    $Res Function(PreviewProgramState) then,
  ) = _$PreviewProgramStateCopyWithImpl<$Res, PreviewProgramState>;
  @useResult
  $Res call({
    RequestState requestState,
    ProgramModel? program,
    int activeIndex,
    String? errorMsg,
    List<String> weeks,
    int selectedWeekIndex,
    bool gymVideo,
  });

  $ProgramModelCopyWith<$Res>? get program;
}

/// @nodoc
class _$PreviewProgramStateCopyWithImpl<$Res, $Val extends PreviewProgramState>
    implements $PreviewProgramStateCopyWith<$Res> {
  _$PreviewProgramStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PreviewProgramState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? program = freezed,
    Object? activeIndex = null,
    Object? errorMsg = freezed,
    Object? weeks = null,
    Object? selectedWeekIndex = null,
    Object? gymVideo = null,
  }) {
    return _then(
      _value.copyWith(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        program: freezed == program
            ? _value.program
            : program // ignore: cast_nullable_to_non_nullable
                  as ProgramModel?,
        activeIndex: null == activeIndex
            ? _value.activeIndex
            : activeIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
        weeks: null == weeks
            ? _value.weeks
            : weeks // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        selectedWeekIndex: null == selectedWeekIndex
            ? _value.selectedWeekIndex
            : selectedWeekIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        gymVideo: null == gymVideo
            ? _value.gymVideo
            : gymVideo // ignore: cast_nullable_to_non_nullable
                  as bool,
      ) as $Val,
    );
  }

  /// Create a copy of PreviewProgramState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProgramModelCopyWith<$Res>? get program {
    if (_value.program == null) {
      return null;
    }

    return $ProgramModelCopyWith<$Res>(_value.program!, (value) {
      return _then(_value.copyWith(program: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PreviewProgramStateImplCopyWith<$Res>
    implements $PreviewProgramStateCopyWith<$Res> {
  factory _$$PreviewProgramStateImplCopyWith(
    _$PreviewProgramStateImpl value,
    $Res Function(_$PreviewProgramStateImpl) then,
  ) = __$$PreviewProgramStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestState requestState,
    ProgramModel? program,
    int activeIndex,
    String? errorMsg,
    List<String> weeks,
    int selectedWeekIndex,
    bool gymVideo,
  });

  @override
  $ProgramModelCopyWith<$Res>? get program;
}

/// @nodoc
class __$$PreviewProgramStateImplCopyWithImpl<$Res>
    extends _$PreviewProgramStateCopyWithImpl<$Res, _$PreviewProgramStateImpl>
    implements _$$PreviewProgramStateImplCopyWith<$Res> {
  __$$PreviewProgramStateImplCopyWithImpl(
    _$PreviewProgramStateImpl _value,
    $Res Function(_$PreviewProgramStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PreviewProgramState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? program = freezed,
    Object? activeIndex = null,
    Object? errorMsg = freezed,
    Object? weeks = null,
    Object? selectedWeekIndex = null,
    Object? gymVideo = null,
  }) {
    return _then(
      _$PreviewProgramStateImpl(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        program: freezed == program
            ? _value.program
            : program // ignore: cast_nullable_to_non_nullable
                  as ProgramModel?,
        activeIndex: null == activeIndex
            ? _value.activeIndex
            : activeIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
        weeks: null == weeks
            ? _value._weeks
            : weeks // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        selectedWeekIndex: null == selectedWeekIndex
            ? _value.selectedWeekIndex
            : selectedWeekIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        gymVideo: null == gymVideo
            ? _value.gymVideo
            : gymVideo // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$PreviewProgramStateImpl implements _PreviewProgramState {
  const _$PreviewProgramStateImpl({
    this.requestState = RequestState.init,
    this.program,
    this.activeIndex = 0,
    this.errorMsg,
    List<String> weeks = const ["Week 1", "Week 2", "Week 3", "week 4"],
    this.selectedWeekIndex = 0,
    this.gymVideo = false,
  }) : _weeks = weeks;

  @override
  @JsonKey()
  final RequestState requestState;
  @override
  final ProgramModel? program;
  @override
  @JsonKey()
  final int activeIndex;
  @override
  final String? errorMsg;
  final List<String> _weeks;
  @override
  @JsonKey()
  List<String> get weeks {
    if (_weeks is EqualUnmodifiableListView) return _weeks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_weeks);
  }

  @override
  @JsonKey()
  final int selectedWeekIndex;
  @override
  @JsonKey()
  final bool gymVideo;

  @override
  String toString() {
    return 'PreviewProgramState(requestState: $requestState, program: $program, activeIndex: $activeIndex, errorMsg: $errorMsg, weeks: $weeks, selectedWeekIndex: $selectedWeekIndex, gymVideo: $gymVideo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PreviewProgramStateImpl &&
            (identical(other.requestState, requestState) ||
                other.requestState == requestState) &&
            (identical(other.program, program) || other.program == program) &&
            (identical(other.activeIndex, activeIndex) ||
                other.activeIndex == activeIndex) &&
            (identical(other.errorMsg, errorMsg) ||
                other.errorMsg == errorMsg) &&
            const DeepCollectionEquality().equals(other._weeks, _weeks) &&
            (identical(other.selectedWeekIndex, selectedWeekIndex) ||
                other.selectedWeekIndex == selectedWeekIndex) &&
            (identical(other.gymVideo, gymVideo) ||
                other.gymVideo == gymVideo));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    requestState,
    program,
    activeIndex,
    errorMsg,
    const DeepCollectionEquality().hash(_weeks),
    selectedWeekIndex,
    gymVideo,
  );

  /// Create a copy of PreviewProgramState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PreviewProgramStateImplCopyWith<_$PreviewProgramStateImpl> get copyWith =>
      __$$PreviewProgramStateImplCopyWithImpl<_$PreviewProgramStateImpl>(
        this,
        _$identity,
      );
}

abstract class _PreviewProgramState implements PreviewProgramState {
  const factory _PreviewProgramState({
    RequestState requestState,
    ProgramModel? program,
    int activeIndex,
    String? errorMsg,
    List<String> weeks,
    int selectedWeekIndex,
    bool gymVideo,
  }) = _$PreviewProgramStateImpl;

  @override
  RequestState get requestState;
  @override
  ProgramModel? get program;
  @override
  int get activeIndex;
  @override
  String? get errorMsg;
  @override
  List<String> get weeks;
  @override
  int get selectedWeekIndex;
  @override
  bool get gymVideo;

  /// Create a copy of PreviewProgramState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PreviewProgramStateImplCopyWith<_$PreviewProgramStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
