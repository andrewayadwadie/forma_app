// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progress_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ProgressResponseModel _$ProgressResponseModelFromJson(
  Map<String, dynamic> json,
) {
  return _ProgressResponseModel.fromJson(json);
}

/// @nodoc
mixin _$ProgressResponseModel {
  bool? get success => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this ProgressResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProgressResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProgressResponseModelCopyWith<ProgressResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProgressResponseModelCopyWith<$Res> {
  factory $ProgressResponseModelCopyWith(
    ProgressResponseModel value,
    $Res Function(ProgressResponseModel) then,
  ) = _$ProgressResponseModelCopyWithImpl<$Res, ProgressResponseModel>;
  @useResult
  $Res call({bool? success, String? message});
}

/// @nodoc
class _$ProgressResponseModelCopyWithImpl<
  $Res,
  $Val extends ProgressResponseModel
>
    implements $ProgressResponseModelCopyWith<$Res> {
  _$ProgressResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProgressResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? success = freezed, Object? message = freezed}) {
    return _then(
      _value.copyWith(
        success: freezed == success
            ? _value.success
            : success // ignore: cast_nullable_to_non_nullable
                  as bool?,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProgressResponseModelImplCopyWith<$Res>
    implements $ProgressResponseModelCopyWith<$Res> {
  factory _$$ProgressResponseModelImplCopyWith(
    _$ProgressResponseModelImpl value,
    $Res Function(_$ProgressResponseModelImpl) then,
  ) = __$$ProgressResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool? success, String? message});
}

/// @nodoc
class __$$ProgressResponseModelImplCopyWithImpl<$Res>
    extends
        _$ProgressResponseModelCopyWithImpl<$Res, _$ProgressResponseModelImpl>
    implements _$$ProgressResponseModelImplCopyWith<$Res> {
  __$$ProgressResponseModelImplCopyWithImpl(
    _$ProgressResponseModelImpl _value,
    $Res Function(_$ProgressResponseModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProgressResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? success = freezed, Object? message = freezed}) {
    return _then(
      _$ProgressResponseModelImpl(
        success: freezed == success
            ? _value.success
            : success // ignore: cast_nullable_to_non_nullable
                  as bool?,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProgressResponseModelImpl extends _ProgressResponseModel {
  const _$ProgressResponseModelImpl({this.success, this.message}) : super._();

  factory _$ProgressResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProgressResponseModelImplFromJson(json);

  @override
  final bool? success;
  @override
  final String? message;

  @override
  String toString() {
    return 'ProgressResponseModel(success: $success, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProgressResponseModelImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success, message);

  /// Create a copy of ProgressResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProgressResponseModelImplCopyWith<_$ProgressResponseModelImpl>
  get copyWith =>
      __$$ProgressResponseModelImplCopyWithImpl<_$ProgressResponseModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ProgressResponseModelImplToJson(this);
  }
}

abstract class _ProgressResponseModel extends ProgressResponseModel {
  const factory _ProgressResponseModel({bool? success, String? message}) =
      _$ProgressResponseModelImpl;
  const _ProgressResponseModel._() : super._();

  factory _ProgressResponseModel.fromJson(Map<String, dynamic> json) =
      _$ProgressResponseModelImpl.fromJson;

  @override
  bool? get success;
  @override
  String? get message;

  /// Create a copy of ProgressResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProgressResponseModelImplCopyWith<_$ProgressResponseModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
