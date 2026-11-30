// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_and_dowloads_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$SavedAndDowloadsEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() getSavedItems,
    required TResult Function() getDownloadItems,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getSavedItems,
    TResult? Function()? getDownloadItems,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getSavedItems,
    TResult Function()? getDownloadItems,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_GetSavedItems value) getSavedItems,
    required TResult Function(_GetDownloadItems value) getDownloadItems,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_GetSavedItems value)? getSavedItems,
    TResult? Function(_GetDownloadItems value)? getDownloadItems,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_GetSavedItems value)? getSavedItems,
    TResult Function(_GetDownloadItems value)? getDownloadItems,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SavedAndDowloadsEventCopyWith<$Res> {
  factory $SavedAndDowloadsEventCopyWith(
    SavedAndDowloadsEvent value,
    $Res Function(SavedAndDowloadsEvent) then,
  ) = _$SavedAndDowloadsEventCopyWithImpl<$Res, SavedAndDowloadsEvent>;
}

/// @nodoc
class _$SavedAndDowloadsEventCopyWithImpl<
  $Res,
  $Val extends SavedAndDowloadsEvent
>
    implements $SavedAndDowloadsEventCopyWith<$Res> {
  _$SavedAndDowloadsEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SavedAndDowloadsEvent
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
    extends _$SavedAndDowloadsEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
    _$StartedImpl _value,
    $Res Function(_$StartedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SavedAndDowloadsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'SavedAndDowloadsEvent.started()';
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
    required TResult Function() getSavedItems,
    required TResult Function() getDownloadItems,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getSavedItems,
    TResult? Function()? getDownloadItems,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getSavedItems,
    TResult Function()? getDownloadItems,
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
    required TResult Function(_GetSavedItems value) getSavedItems,
    required TResult Function(_GetDownloadItems value) getDownloadItems,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_GetSavedItems value)? getSavedItems,
    TResult? Function(_GetDownloadItems value)? getDownloadItems,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_GetSavedItems value)? getSavedItems,
    TResult Function(_GetDownloadItems value)? getDownloadItems,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements SavedAndDowloadsEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
abstract class _$$GetSavedItemsImplCopyWith<$Res> {
  factory _$$GetSavedItemsImplCopyWith(
    _$GetSavedItemsImpl value,
    $Res Function(_$GetSavedItemsImpl) then,
  ) = __$$GetSavedItemsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GetSavedItemsImplCopyWithImpl<$Res>
    extends _$SavedAndDowloadsEventCopyWithImpl<$Res, _$GetSavedItemsImpl>
    implements _$$GetSavedItemsImplCopyWith<$Res> {
  __$$GetSavedItemsImplCopyWithImpl(
    _$GetSavedItemsImpl _value,
    $Res Function(_$GetSavedItemsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SavedAndDowloadsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GetSavedItemsImpl implements _GetSavedItems {
  const _$GetSavedItemsImpl();

  @override
  String toString() {
    return 'SavedAndDowloadsEvent.getSavedItems()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$GetSavedItemsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() getSavedItems,
    required TResult Function() getDownloadItems,
  }) {
    return getSavedItems();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getSavedItems,
    TResult? Function()? getDownloadItems,
  }) {
    return getSavedItems?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getSavedItems,
    TResult Function()? getDownloadItems,
    required TResult orElse(),
  }) {
    if (getSavedItems != null) {
      return getSavedItems();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_GetSavedItems value) getSavedItems,
    required TResult Function(_GetDownloadItems value) getDownloadItems,
  }) {
    return getSavedItems(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_GetSavedItems value)? getSavedItems,
    TResult? Function(_GetDownloadItems value)? getDownloadItems,
  }) {
    return getSavedItems?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_GetSavedItems value)? getSavedItems,
    TResult Function(_GetDownloadItems value)? getDownloadItems,
    required TResult orElse(),
  }) {
    if (getSavedItems != null) {
      return getSavedItems(this);
    }
    return orElse();
  }
}

abstract class _GetSavedItems implements SavedAndDowloadsEvent {
  const factory _GetSavedItems() = _$GetSavedItemsImpl;
}

/// @nodoc
abstract class _$$GetDownloadItemsImplCopyWith<$Res> {
  factory _$$GetDownloadItemsImplCopyWith(
    _$GetDownloadItemsImpl value,
    $Res Function(_$GetDownloadItemsImpl) then,
  ) = __$$GetDownloadItemsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GetDownloadItemsImplCopyWithImpl<$Res>
    extends _$SavedAndDowloadsEventCopyWithImpl<$Res, _$GetDownloadItemsImpl>
    implements _$$GetDownloadItemsImplCopyWith<$Res> {
  __$$GetDownloadItemsImplCopyWithImpl(
    _$GetDownloadItemsImpl _value,
    $Res Function(_$GetDownloadItemsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SavedAndDowloadsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GetDownloadItemsImpl implements _GetDownloadItems {
  const _$GetDownloadItemsImpl();

  @override
  String toString() {
    return 'SavedAndDowloadsEvent.getDownloadItems()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$GetDownloadItemsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() getSavedItems,
    required TResult Function() getDownloadItems,
  }) {
    return getDownloadItems();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getSavedItems,
    TResult? Function()? getDownloadItems,
  }) {
    return getDownloadItems?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getSavedItems,
    TResult Function()? getDownloadItems,
    required TResult orElse(),
  }) {
    if (getDownloadItems != null) {
      return getDownloadItems();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_GetSavedItems value) getSavedItems,
    required TResult Function(_GetDownloadItems value) getDownloadItems,
  }) {
    return getDownloadItems(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_GetSavedItems value)? getSavedItems,
    TResult? Function(_GetDownloadItems value)? getDownloadItems,
  }) {
    return getDownloadItems?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_GetSavedItems value)? getSavedItems,
    TResult Function(_GetDownloadItems value)? getDownloadItems,
    required TResult orElse(),
  }) {
    if (getDownloadItems != null) {
      return getDownloadItems(this);
    }
    return orElse();
  }
}

abstract class _GetDownloadItems implements SavedAndDowloadsEvent {
  const factory _GetDownloadItems() = _$GetDownloadItemsImpl;
}

/// @nodoc
mixin _$SavedAndDowloadsState {
  RequestState get requestState => throw _privateConstructorUsedError;
  List<DayModel> get savedItems => throw _privateConstructorUsedError;
  List<DayModel> get dowloadItems => throw _privateConstructorUsedError;
  String? get errorMsg => throw _privateConstructorUsedError;

  /// Create a copy of SavedAndDowloadsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SavedAndDowloadsStateCopyWith<SavedAndDowloadsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SavedAndDowloadsStateCopyWith<$Res> {
  factory $SavedAndDowloadsStateCopyWith(
    SavedAndDowloadsState value,
    $Res Function(SavedAndDowloadsState) then,
  ) = _$SavedAndDowloadsStateCopyWithImpl<$Res, SavedAndDowloadsState>;
  @useResult
  $Res call({
    RequestState requestState,
    List<DayModel> savedItems,
    List<DayModel> dowloadItems,
    String? errorMsg,
  });
}

/// @nodoc
class _$SavedAndDowloadsStateCopyWithImpl<
  $Res,
  $Val extends SavedAndDowloadsState
>
    implements $SavedAndDowloadsStateCopyWith<$Res> {
  _$SavedAndDowloadsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SavedAndDowloadsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? savedItems = null,
    Object? dowloadItems = null,
    Object? errorMsg = freezed,
  }) {
    return _then(
      _value.copyWith(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        savedItems: null == savedItems
            ? _value.savedItems
            : savedItems // ignore: cast_nullable_to_non_nullable
                  as List<DayModel>,
        dowloadItems: null == dowloadItems
            ? _value.dowloadItems
            : dowloadItems // ignore: cast_nullable_to_non_nullable
                  as List<DayModel>,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SavedAndDowloadsStateImplCopyWith<$Res>
    implements $SavedAndDowloadsStateCopyWith<$Res> {
  factory _$$SavedAndDowloadsStateImplCopyWith(
    _$SavedAndDowloadsStateImpl value,
    $Res Function(_$SavedAndDowloadsStateImpl) then,
  ) = __$$SavedAndDowloadsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestState requestState,
    List<DayModel> savedItems,
    List<DayModel> dowloadItems,
    String? errorMsg,
  });
}

/// @nodoc
class __$$SavedAndDowloadsStateImplCopyWithImpl<$Res>
    extends
        _$SavedAndDowloadsStateCopyWithImpl<$Res, _$SavedAndDowloadsStateImpl>
    implements _$$SavedAndDowloadsStateImplCopyWith<$Res> {
  __$$SavedAndDowloadsStateImplCopyWithImpl(
    _$SavedAndDowloadsStateImpl _value,
    $Res Function(_$SavedAndDowloadsStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SavedAndDowloadsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? savedItems = null,
    Object? dowloadItems = null,
    Object? errorMsg = freezed,
  }) {
    return _then(
      _$SavedAndDowloadsStateImpl(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        savedItems: null == savedItems
            ? _value._savedItems
            : savedItems // ignore: cast_nullable_to_non_nullable
                  as List<DayModel>,
        dowloadItems: null == dowloadItems
            ? _value._dowloadItems
            : dowloadItems // ignore: cast_nullable_to_non_nullable
                  as List<DayModel>,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$SavedAndDowloadsStateImpl implements _SavedAndDowloadsState {
  const _$SavedAndDowloadsStateImpl({
    this.requestState = RequestState.init,
    List<DayModel> savedItems = const [],
    List<DayModel> dowloadItems = const [],
    this.errorMsg,
  }) : _savedItems = savedItems,
       _dowloadItems = dowloadItems;

  @override
  @JsonKey()
  final RequestState requestState;
  final List<DayModel> _savedItems;
  @override
  @JsonKey()
  List<DayModel> get savedItems {
    if (_savedItems is EqualUnmodifiableListView) return _savedItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_savedItems);
  }

  final List<DayModel> _dowloadItems;
  @override
  @JsonKey()
  List<DayModel> get dowloadItems {
    if (_dowloadItems is EqualUnmodifiableListView) return _dowloadItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dowloadItems);
  }

  @override
  final String? errorMsg;

  @override
  String toString() {
    return 'SavedAndDowloadsState(requestState: $requestState, savedItems: $savedItems, dowloadItems: $dowloadItems, errorMsg: $errorMsg)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SavedAndDowloadsStateImpl &&
            (identical(other.requestState, requestState) ||
                other.requestState == requestState) &&
            const DeepCollectionEquality().equals(
              other._savedItems,
              _savedItems,
            ) &&
            const DeepCollectionEquality().equals(
              other._dowloadItems,
              _dowloadItems,
            ) &&
            (identical(other.errorMsg, errorMsg) ||
                other.errorMsg == errorMsg));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    requestState,
    const DeepCollectionEquality().hash(_savedItems),
    const DeepCollectionEquality().hash(_dowloadItems),
    errorMsg,
  );

  /// Create a copy of SavedAndDowloadsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SavedAndDowloadsStateImplCopyWith<_$SavedAndDowloadsStateImpl>
  get copyWith =>
      __$$SavedAndDowloadsStateImplCopyWithImpl<_$SavedAndDowloadsStateImpl>(
        this,
        _$identity,
      );
}

abstract class _SavedAndDowloadsState implements SavedAndDowloadsState {
  const factory _SavedAndDowloadsState({
    RequestState requestState,
    List<DayModel> savedItems,
    List<DayModel> dowloadItems,
    String? errorMsg,
  }) = _$SavedAndDowloadsStateImpl;

  @override
  RequestState get requestState;
  @override
  List<DayModel> get savedItems;
  @override
  List<DayModel> get dowloadItems;
  @override
  String? get errorMsg;

  /// Create a copy of SavedAndDowloadsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SavedAndDowloadsStateImplCopyWith<_$SavedAndDowloadsStateImpl>
  get copyWith => throw _privateConstructorUsedError;
}
