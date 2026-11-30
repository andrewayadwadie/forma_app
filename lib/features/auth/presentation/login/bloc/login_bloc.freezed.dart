// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$LoginEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(
      VerificationFields verificationField,
      String value,
    )
    updateFields,
    required TResult Function() resetTimer,
    required TResult Function() resetState,
    required TResult Function() resendCode,
    required TResult Function() updateTimeCounter,
    required TResult Function() login,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(VerificationFields verificationField, String value)?
    updateFields,
    TResult? Function()? resetTimer,
    TResult? Function()? resetState,
    TResult? Function()? resendCode,
    TResult? Function()? updateTimeCounter,
    TResult? Function()? login,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(VerificationFields verificationField, String value)?
    updateFields,
    TResult Function()? resetTimer,
    TResult Function()? resetState,
    TResult Function()? resendCode,
    TResult Function()? updateTimeCounter,
    TResult Function()? login,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_UpdateFields value) updateFields,
    required TResult Function(_ResetTimer value) resetTimer,
    required TResult Function(_ResetState value) resetState,
    required TResult Function(_ResendCode value) resendCode,
    required TResult Function(_UpdateTimeCounter value) updateTimeCounter,
    required TResult Function(_Login value) login,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateFields value)? updateFields,
    TResult? Function(_ResetTimer value)? resetTimer,
    TResult? Function(_ResetState value)? resetState,
    TResult? Function(_ResendCode value)? resendCode,
    TResult? Function(_UpdateTimeCounter value)? updateTimeCounter,
    TResult? Function(_Login value)? login,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateFields value)? updateFields,
    TResult Function(_ResetTimer value)? resetTimer,
    TResult Function(_ResetState value)? resetState,
    TResult Function(_ResendCode value)? resendCode,
    TResult Function(_UpdateTimeCounter value)? updateTimeCounter,
    TResult Function(_Login value)? login,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginEventCopyWith<$Res> {
  factory $LoginEventCopyWith(
    LoginEvent value,
    $Res Function(LoginEvent) then,
  ) = _$LoginEventCopyWithImpl<$Res, LoginEvent>;
}

/// @nodoc
class _$LoginEventCopyWithImpl<$Res, $Val extends LoginEvent>
    implements $LoginEventCopyWith<$Res> {
  _$LoginEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoginEvent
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
    extends _$LoginEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
    _$StartedImpl _value,
    $Res Function(_$StartedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LoginEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'LoginEvent.started()';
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
    required TResult Function(
      VerificationFields verificationField,
      String value,
    )
    updateFields,
    required TResult Function() resetTimer,
    required TResult Function() resetState,
    required TResult Function() resendCode,
    required TResult Function() updateTimeCounter,
    required TResult Function() login,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(VerificationFields verificationField, String value)?
    updateFields,
    TResult? Function()? resetTimer,
    TResult? Function()? resetState,
    TResult? Function()? resendCode,
    TResult? Function()? updateTimeCounter,
    TResult? Function()? login,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(VerificationFields verificationField, String value)?
    updateFields,
    TResult Function()? resetTimer,
    TResult Function()? resetState,
    TResult Function()? resendCode,
    TResult Function()? updateTimeCounter,
    TResult Function()? login,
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
    required TResult Function(_UpdateFields value) updateFields,
    required TResult Function(_ResetTimer value) resetTimer,
    required TResult Function(_ResetState value) resetState,
    required TResult Function(_ResendCode value) resendCode,
    required TResult Function(_UpdateTimeCounter value) updateTimeCounter,
    required TResult Function(_Login value) login,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateFields value)? updateFields,
    TResult? Function(_ResetTimer value)? resetTimer,
    TResult? Function(_ResetState value)? resetState,
    TResult? Function(_ResendCode value)? resendCode,
    TResult? Function(_UpdateTimeCounter value)? updateTimeCounter,
    TResult? Function(_Login value)? login,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateFields value)? updateFields,
    TResult Function(_ResetTimer value)? resetTimer,
    TResult Function(_ResetState value)? resetState,
    TResult Function(_ResendCode value)? resendCode,
    TResult Function(_UpdateTimeCounter value)? updateTimeCounter,
    TResult Function(_Login value)? login,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements LoginEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
abstract class _$$UpdateFieldsImplCopyWith<$Res> {
  factory _$$UpdateFieldsImplCopyWith(
    _$UpdateFieldsImpl value,
    $Res Function(_$UpdateFieldsImpl) then,
  ) = __$$UpdateFieldsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({VerificationFields verificationField, String value});
}

/// @nodoc
class __$$UpdateFieldsImplCopyWithImpl<$Res>
    extends _$LoginEventCopyWithImpl<$Res, _$UpdateFieldsImpl>
    implements _$$UpdateFieldsImplCopyWith<$Res> {
  __$$UpdateFieldsImplCopyWithImpl(
    _$UpdateFieldsImpl _value,
    $Res Function(_$UpdateFieldsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LoginEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? verificationField = null, Object? value = null}) {
    return _then(
      _$UpdateFieldsImpl(
        null == verificationField
            ? _value.verificationField
            : verificationField // ignore: cast_nullable_to_non_nullable
                  as VerificationFields,
        null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$UpdateFieldsImpl implements _UpdateFields {
  const _$UpdateFieldsImpl(this.verificationField, this.value);

  @override
  final VerificationFields verificationField;
  @override
  final String value;

  @override
  String toString() {
    return 'LoginEvent.updateFields(verificationField: $verificationField, value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateFieldsImpl &&
            (identical(other.verificationField, verificationField) ||
                other.verificationField == verificationField) &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(runtimeType, verificationField, value);

  /// Create a copy of LoginEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateFieldsImplCopyWith<_$UpdateFieldsImpl> get copyWith =>
      __$$UpdateFieldsImplCopyWithImpl<_$UpdateFieldsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(
      VerificationFields verificationField,
      String value,
    )
    updateFields,
    required TResult Function() resetTimer,
    required TResult Function() resetState,
    required TResult Function() resendCode,
    required TResult Function() updateTimeCounter,
    required TResult Function() login,
  }) {
    return updateFields(verificationField, value);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(VerificationFields verificationField, String value)?
    updateFields,
    TResult? Function()? resetTimer,
    TResult? Function()? resetState,
    TResult? Function()? resendCode,
    TResult? Function()? updateTimeCounter,
    TResult? Function()? login,
  }) {
    return updateFields?.call(verificationField, value);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(VerificationFields verificationField, String value)?
    updateFields,
    TResult Function()? resetTimer,
    TResult Function()? resetState,
    TResult Function()? resendCode,
    TResult Function()? updateTimeCounter,
    TResult Function()? login,
    required TResult orElse(),
  }) {
    if (updateFields != null) {
      return updateFields(verificationField, value);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_UpdateFields value) updateFields,
    required TResult Function(_ResetTimer value) resetTimer,
    required TResult Function(_ResetState value) resetState,
    required TResult Function(_ResendCode value) resendCode,
    required TResult Function(_UpdateTimeCounter value) updateTimeCounter,
    required TResult Function(_Login value) login,
  }) {
    return updateFields(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateFields value)? updateFields,
    TResult? Function(_ResetTimer value)? resetTimer,
    TResult? Function(_ResetState value)? resetState,
    TResult? Function(_ResendCode value)? resendCode,
    TResult? Function(_UpdateTimeCounter value)? updateTimeCounter,
    TResult? Function(_Login value)? login,
  }) {
    return updateFields?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateFields value)? updateFields,
    TResult Function(_ResetTimer value)? resetTimer,
    TResult Function(_ResetState value)? resetState,
    TResult Function(_ResendCode value)? resendCode,
    TResult Function(_UpdateTimeCounter value)? updateTimeCounter,
    TResult Function(_Login value)? login,
    required TResult orElse(),
  }) {
    if (updateFields != null) {
      return updateFields(this);
    }
    return orElse();
  }
}

abstract class _UpdateFields implements LoginEvent {
  const factory _UpdateFields(
    VerificationFields verificationField,
    String value,
  ) = _$UpdateFieldsImpl;

  VerificationFields get verificationField;
  String get value;

  /// Create a copy of LoginEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateFieldsImplCopyWith<_$UpdateFieldsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ResetTimerImplCopyWith<$Res> {
  factory _$$ResetTimerImplCopyWith(
    _$ResetTimerImpl value,
    $Res Function(_$ResetTimerImpl) then,
  ) = __$$ResetTimerImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResetTimerImplCopyWithImpl<$Res>
    extends _$LoginEventCopyWithImpl<$Res, _$ResetTimerImpl>
    implements _$$ResetTimerImplCopyWith<$Res> {
  __$$ResetTimerImplCopyWithImpl(
    _$ResetTimerImpl _value,
    $Res Function(_$ResetTimerImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LoginEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ResetTimerImpl implements _ResetTimer {
  const _$ResetTimerImpl();

  @override
  String toString() {
    return 'LoginEvent.resetTimer()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ResetTimerImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(
      VerificationFields verificationField,
      String value,
    )
    updateFields,
    required TResult Function() resetTimer,
    required TResult Function() resetState,
    required TResult Function() resendCode,
    required TResult Function() updateTimeCounter,
    required TResult Function() login,
  }) {
    return resetTimer();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(VerificationFields verificationField, String value)?
    updateFields,
    TResult? Function()? resetTimer,
    TResult? Function()? resetState,
    TResult? Function()? resendCode,
    TResult? Function()? updateTimeCounter,
    TResult? Function()? login,
  }) {
    return resetTimer?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(VerificationFields verificationField, String value)?
    updateFields,
    TResult Function()? resetTimer,
    TResult Function()? resetState,
    TResult Function()? resendCode,
    TResult Function()? updateTimeCounter,
    TResult Function()? login,
    required TResult orElse(),
  }) {
    if (resetTimer != null) {
      return resetTimer();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_UpdateFields value) updateFields,
    required TResult Function(_ResetTimer value) resetTimer,
    required TResult Function(_ResetState value) resetState,
    required TResult Function(_ResendCode value) resendCode,
    required TResult Function(_UpdateTimeCounter value) updateTimeCounter,
    required TResult Function(_Login value) login,
  }) {
    return resetTimer(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateFields value)? updateFields,
    TResult? Function(_ResetTimer value)? resetTimer,
    TResult? Function(_ResetState value)? resetState,
    TResult? Function(_ResendCode value)? resendCode,
    TResult? Function(_UpdateTimeCounter value)? updateTimeCounter,
    TResult? Function(_Login value)? login,
  }) {
    return resetTimer?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateFields value)? updateFields,
    TResult Function(_ResetTimer value)? resetTimer,
    TResult Function(_ResetState value)? resetState,
    TResult Function(_ResendCode value)? resendCode,
    TResult Function(_UpdateTimeCounter value)? updateTimeCounter,
    TResult Function(_Login value)? login,
    required TResult orElse(),
  }) {
    if (resetTimer != null) {
      return resetTimer(this);
    }
    return orElse();
  }
}

abstract class _ResetTimer implements LoginEvent {
  const factory _ResetTimer() = _$ResetTimerImpl;
}

/// @nodoc
abstract class _$$ResetStateImplCopyWith<$Res> {
  factory _$$ResetStateImplCopyWith(
    _$ResetStateImpl value,
    $Res Function(_$ResetStateImpl) then,
  ) = __$$ResetStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResetStateImplCopyWithImpl<$Res>
    extends _$LoginEventCopyWithImpl<$Res, _$ResetStateImpl>
    implements _$$ResetStateImplCopyWith<$Res> {
  __$$ResetStateImplCopyWithImpl(
    _$ResetStateImpl _value,
    $Res Function(_$ResetStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LoginEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ResetStateImpl implements _ResetState {
  const _$ResetStateImpl();

  @override
  String toString() {
    return 'LoginEvent.resetState()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ResetStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(
      VerificationFields verificationField,
      String value,
    )
    updateFields,
    required TResult Function() resetTimer,
    required TResult Function() resetState,
    required TResult Function() resendCode,
    required TResult Function() updateTimeCounter,
    required TResult Function() login,
  }) {
    return resetState();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(VerificationFields verificationField, String value)?
    updateFields,
    TResult? Function()? resetTimer,
    TResult? Function()? resetState,
    TResult? Function()? resendCode,
    TResult? Function()? updateTimeCounter,
    TResult? Function()? login,
  }) {
    return resetState?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(VerificationFields verificationField, String value)?
    updateFields,
    TResult Function()? resetTimer,
    TResult Function()? resetState,
    TResult Function()? resendCode,
    TResult Function()? updateTimeCounter,
    TResult Function()? login,
    required TResult orElse(),
  }) {
    if (resetState != null) {
      return resetState();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_UpdateFields value) updateFields,
    required TResult Function(_ResetTimer value) resetTimer,
    required TResult Function(_ResetState value) resetState,
    required TResult Function(_ResendCode value) resendCode,
    required TResult Function(_UpdateTimeCounter value) updateTimeCounter,
    required TResult Function(_Login value) login,
  }) {
    return resetState(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateFields value)? updateFields,
    TResult? Function(_ResetTimer value)? resetTimer,
    TResult? Function(_ResetState value)? resetState,
    TResult? Function(_ResendCode value)? resendCode,
    TResult? Function(_UpdateTimeCounter value)? updateTimeCounter,
    TResult? Function(_Login value)? login,
  }) {
    return resetState?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateFields value)? updateFields,
    TResult Function(_ResetTimer value)? resetTimer,
    TResult Function(_ResetState value)? resetState,
    TResult Function(_ResendCode value)? resendCode,
    TResult Function(_UpdateTimeCounter value)? updateTimeCounter,
    TResult Function(_Login value)? login,
    required TResult orElse(),
  }) {
    if (resetState != null) {
      return resetState(this);
    }
    return orElse();
  }
}

abstract class _ResetState implements LoginEvent {
  const factory _ResetState() = _$ResetStateImpl;
}

/// @nodoc
abstract class _$$ResendCodeImplCopyWith<$Res> {
  factory _$$ResendCodeImplCopyWith(
    _$ResendCodeImpl value,
    $Res Function(_$ResendCodeImpl) then,
  ) = __$$ResendCodeImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResendCodeImplCopyWithImpl<$Res>
    extends _$LoginEventCopyWithImpl<$Res, _$ResendCodeImpl>
    implements _$$ResendCodeImplCopyWith<$Res> {
  __$$ResendCodeImplCopyWithImpl(
    _$ResendCodeImpl _value,
    $Res Function(_$ResendCodeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LoginEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ResendCodeImpl implements _ResendCode {
  const _$ResendCodeImpl();

  @override
  String toString() {
    return 'LoginEvent.resendCode()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ResendCodeImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(
      VerificationFields verificationField,
      String value,
    )
    updateFields,
    required TResult Function() resetTimer,
    required TResult Function() resetState,
    required TResult Function() resendCode,
    required TResult Function() updateTimeCounter,
    required TResult Function() login,
  }) {
    return resendCode();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(VerificationFields verificationField, String value)?
    updateFields,
    TResult? Function()? resetTimer,
    TResult? Function()? resetState,
    TResult? Function()? resendCode,
    TResult? Function()? updateTimeCounter,
    TResult? Function()? login,
  }) {
    return resendCode?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(VerificationFields verificationField, String value)?
    updateFields,
    TResult Function()? resetTimer,
    TResult Function()? resetState,
    TResult Function()? resendCode,
    TResult Function()? updateTimeCounter,
    TResult Function()? login,
    required TResult orElse(),
  }) {
    if (resendCode != null) {
      return resendCode();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_UpdateFields value) updateFields,
    required TResult Function(_ResetTimer value) resetTimer,
    required TResult Function(_ResetState value) resetState,
    required TResult Function(_ResendCode value) resendCode,
    required TResult Function(_UpdateTimeCounter value) updateTimeCounter,
    required TResult Function(_Login value) login,
  }) {
    return resendCode(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateFields value)? updateFields,
    TResult? Function(_ResetTimer value)? resetTimer,
    TResult? Function(_ResetState value)? resetState,
    TResult? Function(_ResendCode value)? resendCode,
    TResult? Function(_UpdateTimeCounter value)? updateTimeCounter,
    TResult? Function(_Login value)? login,
  }) {
    return resendCode?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateFields value)? updateFields,
    TResult Function(_ResetTimer value)? resetTimer,
    TResult Function(_ResetState value)? resetState,
    TResult Function(_ResendCode value)? resendCode,
    TResult Function(_UpdateTimeCounter value)? updateTimeCounter,
    TResult Function(_Login value)? login,
    required TResult orElse(),
  }) {
    if (resendCode != null) {
      return resendCode(this);
    }
    return orElse();
  }
}

abstract class _ResendCode implements LoginEvent {
  const factory _ResendCode() = _$ResendCodeImpl;
}

/// @nodoc
abstract class _$$UpdateTimeCounterImplCopyWith<$Res> {
  factory _$$UpdateTimeCounterImplCopyWith(
    _$UpdateTimeCounterImpl value,
    $Res Function(_$UpdateTimeCounterImpl) then,
  ) = __$$UpdateTimeCounterImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$UpdateTimeCounterImplCopyWithImpl<$Res>
    extends _$LoginEventCopyWithImpl<$Res, _$UpdateTimeCounterImpl>
    implements _$$UpdateTimeCounterImplCopyWith<$Res> {
  __$$UpdateTimeCounterImplCopyWithImpl(
    _$UpdateTimeCounterImpl _value,
    $Res Function(_$UpdateTimeCounterImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LoginEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$UpdateTimeCounterImpl implements _UpdateTimeCounter {
  const _$UpdateTimeCounterImpl();

  @override
  String toString() {
    return 'LoginEvent.updateTimeCounter()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$UpdateTimeCounterImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(
      VerificationFields verificationField,
      String value,
    )
    updateFields,
    required TResult Function() resetTimer,
    required TResult Function() resetState,
    required TResult Function() resendCode,
    required TResult Function() updateTimeCounter,
    required TResult Function() login,
  }) {
    return updateTimeCounter();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(VerificationFields verificationField, String value)?
    updateFields,
    TResult? Function()? resetTimer,
    TResult? Function()? resetState,
    TResult? Function()? resendCode,
    TResult? Function()? updateTimeCounter,
    TResult? Function()? login,
  }) {
    return updateTimeCounter?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(VerificationFields verificationField, String value)?
    updateFields,
    TResult Function()? resetTimer,
    TResult Function()? resetState,
    TResult Function()? resendCode,
    TResult Function()? updateTimeCounter,
    TResult Function()? login,
    required TResult orElse(),
  }) {
    if (updateTimeCounter != null) {
      return updateTimeCounter();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_UpdateFields value) updateFields,
    required TResult Function(_ResetTimer value) resetTimer,
    required TResult Function(_ResetState value) resetState,
    required TResult Function(_ResendCode value) resendCode,
    required TResult Function(_UpdateTimeCounter value) updateTimeCounter,
    required TResult Function(_Login value) login,
  }) {
    return updateTimeCounter(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateFields value)? updateFields,
    TResult? Function(_ResetTimer value)? resetTimer,
    TResult? Function(_ResetState value)? resetState,
    TResult? Function(_ResendCode value)? resendCode,
    TResult? Function(_UpdateTimeCounter value)? updateTimeCounter,
    TResult? Function(_Login value)? login,
  }) {
    return updateTimeCounter?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateFields value)? updateFields,
    TResult Function(_ResetTimer value)? resetTimer,
    TResult Function(_ResetState value)? resetState,
    TResult Function(_ResendCode value)? resendCode,
    TResult Function(_UpdateTimeCounter value)? updateTimeCounter,
    TResult Function(_Login value)? login,
    required TResult orElse(),
  }) {
    if (updateTimeCounter != null) {
      return updateTimeCounter(this);
    }
    return orElse();
  }
}

abstract class _UpdateTimeCounter implements LoginEvent {
  const factory _UpdateTimeCounter() = _$UpdateTimeCounterImpl;
}

/// @nodoc
abstract class _$$LoginImplCopyWith<$Res> {
  factory _$$LoginImplCopyWith(
    _$LoginImpl value,
    $Res Function(_$LoginImpl) then,
  ) = __$$LoginImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoginImplCopyWithImpl<$Res>
    extends _$LoginEventCopyWithImpl<$Res, _$LoginImpl>
    implements _$$LoginImplCopyWith<$Res> {
  __$$LoginImplCopyWithImpl(
    _$LoginImpl _value,
    $Res Function(_$LoginImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LoginEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoginImpl implements _Login {
  const _$LoginImpl();

  @override
  String toString() {
    return 'LoginEvent.login()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoginImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(
      VerificationFields verificationField,
      String value,
    )
    updateFields,
    required TResult Function() resetTimer,
    required TResult Function() resetState,
    required TResult Function() resendCode,
    required TResult Function() updateTimeCounter,
    required TResult Function() login,
  }) {
    return login();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(VerificationFields verificationField, String value)?
    updateFields,
    TResult? Function()? resetTimer,
    TResult? Function()? resetState,
    TResult? Function()? resendCode,
    TResult? Function()? updateTimeCounter,
    TResult? Function()? login,
  }) {
    return login?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(VerificationFields verificationField, String value)?
    updateFields,
    TResult Function()? resetTimer,
    TResult Function()? resetState,
    TResult Function()? resendCode,
    TResult Function()? updateTimeCounter,
    TResult Function()? login,
    required TResult orElse(),
  }) {
    if (login != null) {
      return login();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_UpdateFields value) updateFields,
    required TResult Function(_ResetTimer value) resetTimer,
    required TResult Function(_ResetState value) resetState,
    required TResult Function(_ResendCode value) resendCode,
    required TResult Function(_UpdateTimeCounter value) updateTimeCounter,
    required TResult Function(_Login value) login,
  }) {
    return login(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_UpdateFields value)? updateFields,
    TResult? Function(_ResetTimer value)? resetTimer,
    TResult? Function(_ResetState value)? resetState,
    TResult? Function(_ResendCode value)? resendCode,
    TResult? Function(_UpdateTimeCounter value)? updateTimeCounter,
    TResult? Function(_Login value)? login,
  }) {
    return login?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_UpdateFields value)? updateFields,
    TResult Function(_ResetTimer value)? resetTimer,
    TResult Function(_ResetState value)? resetState,
    TResult Function(_ResendCode value)? resendCode,
    TResult Function(_UpdateTimeCounter value)? updateTimeCounter,
    TResult Function(_Login value)? login,
    required TResult orElse(),
  }) {
    if (login != null) {
      return login(this);
    }
    return orElse();
  }
}

abstract class _Login implements LoginEvent {
  const factory _Login() = _$LoginImpl;
}

/// @nodoc
mixin _$LoginState {
  RequestState get requestState => throw _privateConstructorUsedError;
  int get seconds => throw _privateConstructorUsedError;
  String? get verifyId => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String? get verificationCode => throw _privateConstructorUsedError;
  String? get errorMsg => throw _privateConstructorUsedError;
  UserModel? get user => throw _privateConstructorUsedError;

  /// Create a copy of LoginState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LoginStateCopyWith<LoginState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginStateCopyWith<$Res> {
  factory $LoginStateCopyWith(
    LoginState value,
    $Res Function(LoginState) then,
  ) = _$LoginStateCopyWithImpl<$Res, LoginState>;
  @useResult
  $Res call({
    RequestState requestState,
    int seconds,
    String? verifyId,
    String? phoneNumber,
    String? verificationCode,
    String? errorMsg,
    UserModel? user,
  });

  $UserModelCopyWith<$Res>? get user;
}

/// @nodoc
class _$LoginStateCopyWithImpl<$Res, $Val extends LoginState>
    implements $LoginStateCopyWith<$Res> {
  _$LoginStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoginState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? seconds = null,
    Object? verifyId = freezed,
    Object? phoneNumber = freezed,
    Object? verificationCode = freezed,
    Object? errorMsg = freezed,
    Object? user = freezed,
  }) {
    return _then(
      _value.copyWith(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        seconds: null == seconds
            ? _value.seconds
            : seconds // ignore: cast_nullable_to_non_nullable
                  as int,
        verifyId: freezed == verifyId
            ? _value.verifyId
            : verifyId // ignore: cast_nullable_to_non_nullable
                  as String?,
        phoneNumber: freezed == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        verificationCode: freezed == verificationCode
            ? _value.verificationCode
            : verificationCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
        user: freezed == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as UserModel?,
      ) as $Val,
    );
  }

  /// Create a copy of LoginState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $UserModelCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoginStateImplCopyWith<$Res>
    implements $LoginStateCopyWith<$Res> {
  factory _$$LoginStateImplCopyWith(
    _$LoginStateImpl value,
    $Res Function(_$LoginStateImpl) then,
  ) = __$$LoginStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestState requestState,
    int seconds,
    String? verifyId,
    String? phoneNumber,
    String? verificationCode,
    String? errorMsg,
    UserModel? user,
  });

  @override
  $UserModelCopyWith<$Res>? get user;
}

/// @nodoc
class __$$LoginStateImplCopyWithImpl<$Res>
    extends _$LoginStateCopyWithImpl<$Res, _$LoginStateImpl>
    implements _$$LoginStateImplCopyWith<$Res> {
  __$$LoginStateImplCopyWithImpl(
    _$LoginStateImpl _value,
    $Res Function(_$LoginStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LoginState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? seconds = null,
    Object? verifyId = freezed,
    Object? phoneNumber = freezed,
    Object? verificationCode = freezed,
    Object? errorMsg = freezed,
    Object? user = freezed,
  }) {
    return _then(
      _$LoginStateImpl(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        seconds: null == seconds
            ? _value.seconds
            : seconds // ignore: cast_nullable_to_non_nullable
                  as int,
        verifyId: freezed == verifyId
            ? _value.verifyId
            : verifyId // ignore: cast_nullable_to_non_nullable
                  as String?,
        phoneNumber: freezed == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        verificationCode: freezed == verificationCode
            ? _value.verificationCode
            : verificationCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
        user: freezed == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as UserModel?,
      ),
    );
  }
}

/// @nodoc

class _$LoginStateImpl implements _LoginState {
  const _$LoginStateImpl({
    this.requestState = RequestState.init,
    this.seconds = 59,
    this.verifyId,
    this.phoneNumber,
    this.verificationCode,
    this.errorMsg,
    this.user,
  });

  @override
  @JsonKey()
  final RequestState requestState;
  @override
  @JsonKey()
  final int seconds;
  @override
  final String? verifyId;
  @override
  final String? phoneNumber;
  @override
  final String? verificationCode;
  @override
  final String? errorMsg;
  @override
  final UserModel? user;

  @override
  String toString() {
    return 'LoginState(requestState: $requestState, seconds: $seconds, verifyId: $verifyId, phoneNumber: $phoneNumber, verificationCode: $verificationCode, errorMsg: $errorMsg, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginStateImpl &&
            (identical(other.requestState, requestState) ||
                other.requestState == requestState) &&
            (identical(other.seconds, seconds) || other.seconds == seconds) &&
            (identical(other.verifyId, verifyId) ||
                other.verifyId == verifyId) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.verificationCode, verificationCode) ||
                other.verificationCode == verificationCode) &&
            (identical(other.errorMsg, errorMsg) ||
                other.errorMsg == errorMsg) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    requestState,
    seconds,
    verifyId,
    phoneNumber,
    verificationCode,
    errorMsg,
    user,
  );

  /// Create a copy of LoginState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginStateImplCopyWith<_$LoginStateImpl> get copyWith =>
      __$$LoginStateImplCopyWithImpl<_$LoginStateImpl>(this, _$identity);
}

abstract class _LoginState implements LoginState {
  const factory _LoginState({
    RequestState requestState,
    int seconds,
    String? verifyId,
    String? phoneNumber,
    String? verificationCode,
    String? errorMsg,
    UserModel? user,
  }) = _$LoginStateImpl;

  @override
  RequestState get requestState;
  @override
  int get seconds;
  @override
  String? get verifyId;
  @override
  String? get phoneNumber;
  @override
  String? get verificationCode;
  @override
  String? get errorMsg;
  @override
  UserModel? get user;

  /// Create a copy of LoginState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoginStateImplCopyWith<_$LoginStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
