// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'terms_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$TermsEvent {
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
abstract class $TermsEventCopyWith<$Res> {
  factory $TermsEventCopyWith(
    TermsEvent value,
    $Res Function(TermsEvent) then,
  ) = _$TermsEventCopyWithImpl<$Res, TermsEvent>;
}

/// @nodoc
class _$TermsEventCopyWithImpl<$Res, $Val extends TermsEvent>
    implements $TermsEventCopyWith<$Res> {
  _$TermsEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TermsEvent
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
    extends _$TermsEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
    _$StartedImpl _value,
    $Res Function(_$StartedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TermsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'TermsEvent.started()';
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

abstract class _Started implements TermsEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
mixin _$TermsState {
  RequestState get requestState => throw _privateConstructorUsedError;
  TermsModel? get terms => throw _privateConstructorUsedError;
  String? get errorMsg => throw _privateConstructorUsedError;

  /// Create a copy of TermsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TermsStateCopyWith<TermsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TermsStateCopyWith<$Res> {
  factory $TermsStateCopyWith(
    TermsState value,
    $Res Function(TermsState) then,
  ) = _$TermsStateCopyWithImpl<$Res, TermsState>;
  @useResult
  $Res call({RequestState requestState, TermsModel? terms, String? errorMsg});

  $TermsModelCopyWith<$Res>? get terms;
}

/// @nodoc
class _$TermsStateCopyWithImpl<$Res, $Val extends TermsState>
    implements $TermsStateCopyWith<$Res> {
  _$TermsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TermsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? terms = freezed,
    Object? errorMsg = freezed,
  }) {
    return _then(
      _value.copyWith(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        terms: freezed == terms
            ? _value.terms
            : terms // ignore: cast_nullable_to_non_nullable
                  as TermsModel?,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
      ) as $Val,
    );
  }

  /// Create a copy of TermsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TermsModelCopyWith<$Res>? get terms {
    if (_value.terms == null) {
      return null;
    }

    return $TermsModelCopyWith<$Res>(_value.terms!, (value) {
      return _then(_value.copyWith(terms: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TermsStateImplCopyWith<$Res>
    implements $TermsStateCopyWith<$Res> {
  factory _$$TermsStateImplCopyWith(
    _$TermsStateImpl value,
    $Res Function(_$TermsStateImpl) then,
  ) = __$$TermsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({RequestState requestState, TermsModel? terms, String? errorMsg});

  @override
  $TermsModelCopyWith<$Res>? get terms;
}

/// @nodoc
class __$$TermsStateImplCopyWithImpl<$Res>
    extends _$TermsStateCopyWithImpl<$Res, _$TermsStateImpl>
    implements _$$TermsStateImplCopyWith<$Res> {
  __$$TermsStateImplCopyWithImpl(
    _$TermsStateImpl _value,
    $Res Function(_$TermsStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TermsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? terms = freezed,
    Object? errorMsg = freezed,
  }) {
    return _then(
      _$TermsStateImpl(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        terms: freezed == terms
            ? _value.terms
            : terms // ignore: cast_nullable_to_non_nullable
                  as TermsModel?,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$TermsStateImpl implements _TermsState {
  const _$TermsStateImpl({
    this.requestState = RequestState.init,
    this.terms,
    this.errorMsg,
  });

  @override
  @JsonKey()
  final RequestState requestState;
  @override
  final TermsModel? terms;
  @override
  final String? errorMsg;

  @override
  String toString() {
    return 'TermsState(requestState: $requestState, terms: $terms, errorMsg: $errorMsg)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TermsStateImpl &&
            (identical(other.requestState, requestState) ||
                other.requestState == requestState) &&
            (identical(other.terms, terms) || other.terms == terms) &&
            (identical(other.errorMsg, errorMsg) ||
                other.errorMsg == errorMsg));
  }

  @override
  int get hashCode => Object.hash(runtimeType, requestState, terms, errorMsg);

  /// Create a copy of TermsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TermsStateImplCopyWith<_$TermsStateImpl> get copyWith =>
      __$$TermsStateImplCopyWithImpl<_$TermsStateImpl>(this, _$identity);
}

abstract class _TermsState implements TermsState {
  const factory _TermsState({
    RequestState requestState,
    TermsModel? terms,
    String? errorMsg,
  }) = _$TermsStateImpl;

  @override
  RequestState get requestState;
  @override
  TermsModel? get terms;
  @override
  String? get errorMsg;

  /// Create a copy of TermsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TermsStateImplCopyWith<_$TermsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
