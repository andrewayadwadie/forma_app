// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscriptions_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$SubscriptionsEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String id) subscribeToPackage,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String id)? subscribeToPackage,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String id)? subscribeToPackage,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SubscribeToPackage value) subscribeToPackage,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SubscribeToPackage value)? subscribeToPackage,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SubscribeToPackage value)? subscribeToPackage,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionsEventCopyWith<$Res> {
  factory $SubscriptionsEventCopyWith(
    SubscriptionsEvent value,
    $Res Function(SubscriptionsEvent) then,
  ) = _$SubscriptionsEventCopyWithImpl<$Res, SubscriptionsEvent>;
}

/// @nodoc
class _$SubscriptionsEventCopyWithImpl<$Res, $Val extends SubscriptionsEvent>
    implements $SubscriptionsEventCopyWith<$Res> {
  _$SubscriptionsEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionsEvent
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
    extends _$SubscriptionsEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
    _$StartedImpl _value,
    $Res Function(_$StartedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'SubscriptionsEvent.started()';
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
    required TResult Function(String id) subscribeToPackage,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String id)? subscribeToPackage,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String id)? subscribeToPackage,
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
    required TResult Function(_SubscribeToPackage value) subscribeToPackage,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SubscribeToPackage value)? subscribeToPackage,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SubscribeToPackage value)? subscribeToPackage,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements SubscriptionsEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
abstract class _$$SubscribeToPackageImplCopyWith<$Res> {
  factory _$$SubscribeToPackageImplCopyWith(
    _$SubscribeToPackageImpl value,
    $Res Function(_$SubscribeToPackageImpl) then,
  ) = __$$SubscribeToPackageImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id});
}

/// @nodoc
class __$$SubscribeToPackageImplCopyWithImpl<$Res>
    extends _$SubscriptionsEventCopyWithImpl<$Res, _$SubscribeToPackageImpl>
    implements _$$SubscribeToPackageImplCopyWith<$Res> {
  __$$SubscribeToPackageImplCopyWithImpl(
    _$SubscribeToPackageImpl _value,
    $Res Function(_$SubscribeToPackageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null}) {
    return _then(
      _$SubscribeToPackageImpl(
        null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$SubscribeToPackageImpl implements _SubscribeToPackage {
  const _$SubscribeToPackageImpl(this.id);

  @override
  final String id;

  @override
  String toString() {
    return 'SubscriptionsEvent.subscribeToPackage(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscribeToPackageImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of SubscriptionsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscribeToPackageImplCopyWith<_$SubscribeToPackageImpl> get copyWith =>
      __$$SubscribeToPackageImplCopyWithImpl<_$SubscribeToPackageImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String id) subscribeToPackage,
  }) {
    return subscribeToPackage(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String id)? subscribeToPackage,
  }) {
    return subscribeToPackage?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String id)? subscribeToPackage,
    required TResult orElse(),
  }) {
    if (subscribeToPackage != null) {
      return subscribeToPackage(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SubscribeToPackage value) subscribeToPackage,
  }) {
    return subscribeToPackage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SubscribeToPackage value)? subscribeToPackage,
  }) {
    return subscribeToPackage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SubscribeToPackage value)? subscribeToPackage,
    required TResult orElse(),
  }) {
    if (subscribeToPackage != null) {
      return subscribeToPackage(this);
    }
    return orElse();
  }
}

abstract class _SubscribeToPackage implements SubscriptionsEvent {
  const factory _SubscribeToPackage(String id) = _$SubscribeToPackageImpl;

  String get id;

  /// Create a copy of SubscriptionsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscribeToPackageImplCopyWith<_$SubscribeToPackageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$SubscriptionsState {
  RequestState get requestState => throw _privateConstructorUsedError;
  List<SubscriptionModel> get subscriptions =>
      throw _privateConstructorUsedError;
  String? get errorMsg => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionsStateCopyWith<SubscriptionsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionsStateCopyWith<$Res> {
  factory $SubscriptionsStateCopyWith(
    SubscriptionsState value,
    $Res Function(SubscriptionsState) then,
  ) = _$SubscriptionsStateCopyWithImpl<$Res, SubscriptionsState>;
  @useResult
  $Res call({
    RequestState requestState,
    List<SubscriptionModel> subscriptions,
    String? errorMsg,
  });
}

/// @nodoc
class _$SubscriptionsStateCopyWithImpl<$Res, $Val extends SubscriptionsState>
    implements $SubscriptionsStateCopyWith<$Res> {
  _$SubscriptionsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? subscriptions = null,
    Object? errorMsg = freezed,
  }) {
    return _then(
      _value.copyWith(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        subscriptions: null == subscriptions
            ? _value.subscriptions
            : subscriptions // ignore: cast_nullable_to_non_nullable
                  as List<SubscriptionModel>,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionsStateImplCopyWith<$Res>
    implements $SubscriptionsStateCopyWith<$Res> {
  factory _$$SubscriptionsStateImplCopyWith(
    _$SubscriptionsStateImpl value,
    $Res Function(_$SubscriptionsStateImpl) then,
  ) = __$$SubscriptionsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestState requestState,
    List<SubscriptionModel> subscriptions,
    String? errorMsg,
  });
}

/// @nodoc
class __$$SubscriptionsStateImplCopyWithImpl<$Res>
    extends _$SubscriptionsStateCopyWithImpl<$Res, _$SubscriptionsStateImpl>
    implements _$$SubscriptionsStateImplCopyWith<$Res> {
  __$$SubscriptionsStateImplCopyWithImpl(
    _$SubscriptionsStateImpl _value,
    $Res Function(_$SubscriptionsStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? subscriptions = null,
    Object? errorMsg = freezed,
  }) {
    return _then(
      _$SubscriptionsStateImpl(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        subscriptions: null == subscriptions
            ? _value._subscriptions
            : subscriptions // ignore: cast_nullable_to_non_nullable
                  as List<SubscriptionModel>,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$SubscriptionsStateImpl implements _SubscriptionsState {
  const _$SubscriptionsStateImpl({
    this.requestState = RequestState.init,
    List<SubscriptionModel> subscriptions = const [],
    this.errorMsg,
  }) : _subscriptions = subscriptions;

  @override
  @JsonKey()
  final RequestState requestState;
  final List<SubscriptionModel> _subscriptions;
  @override
  @JsonKey()
  List<SubscriptionModel> get subscriptions {
    if (_subscriptions is EqualUnmodifiableListView) return _subscriptions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subscriptions);
  }

  @override
  final String? errorMsg;

  @override
  String toString() {
    return 'SubscriptionsState(requestState: $requestState, subscriptions: $subscriptions, errorMsg: $errorMsg)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionsStateImpl &&
            (identical(other.requestState, requestState) ||
                other.requestState == requestState) &&
            const DeepCollectionEquality().equals(
              other._subscriptions,
              _subscriptions,
            ) &&
            (identical(other.errorMsg, errorMsg) ||
                other.errorMsg == errorMsg));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    requestState,
    const DeepCollectionEquality().hash(_subscriptions),
    errorMsg,
  );

  /// Create a copy of SubscriptionsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionsStateImplCopyWith<_$SubscriptionsStateImpl> get copyWith =>
      __$$SubscriptionsStateImplCopyWithImpl<_$SubscriptionsStateImpl>(
        this,
        _$identity,
      );
}

abstract class _SubscriptionsState implements SubscriptionsState {
  const factory _SubscriptionsState({
    RequestState requestState,
    List<SubscriptionModel> subscriptions,
    String? errorMsg,
  }) = _$SubscriptionsStateImpl;

  @override
  RequestState get requestState;
  @override
  List<SubscriptionModel> get subscriptions;
  @override
  String? get errorMsg;

  /// Create a copy of SubscriptionsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionsStateImplCopyWith<_$SubscriptionsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
