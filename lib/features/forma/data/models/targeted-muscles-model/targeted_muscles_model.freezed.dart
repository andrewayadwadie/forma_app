// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'targeted_muscles_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TargetedMuscleModel _$TargetedMuscleModelFromJson(Map<String, dynamic> json) {
  return _TargetedMuscleModel.fromJson(json);
}

/// @nodoc
mixin _$TargetedMuscleModel {
  String? get muscle => throw _privateConstructorUsedError;
  double? get percentage => throw _privateConstructorUsedError;

  /// Serializes this TargetedMuscleModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TargetedMuscleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TargetedMuscleModelCopyWith<TargetedMuscleModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TargetedMuscleModelCopyWith<$Res> {
  factory $TargetedMuscleModelCopyWith(
    TargetedMuscleModel value,
    $Res Function(TargetedMuscleModel) then,
  ) = _$TargetedMuscleModelCopyWithImpl<$Res, TargetedMuscleModel>;
  @useResult
  $Res call({String? muscle, double? percentage});
}

/// @nodoc
class _$TargetedMuscleModelCopyWithImpl<$Res, $Val extends TargetedMuscleModel>
    implements $TargetedMuscleModelCopyWith<$Res> {
  _$TargetedMuscleModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TargetedMuscleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? muscle = freezed, Object? percentage = freezed}) {
    return _then(
      _value.copyWith(
        muscle: freezed == muscle
            ? _value.muscle
            : muscle // ignore: cast_nullable_to_non_nullable
                  as String?,
        percentage: freezed == percentage
            ? _value.percentage
            : percentage // ignore: cast_nullable_to_non_nullable
                  as double?,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TargetedMuscleModelImplCopyWith<$Res>
    implements $TargetedMuscleModelCopyWith<$Res> {
  factory _$$TargetedMuscleModelImplCopyWith(
    _$TargetedMuscleModelImpl value,
    $Res Function(_$TargetedMuscleModelImpl) then,
  ) = __$$TargetedMuscleModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? muscle, double? percentage});
}

/// @nodoc
class __$$TargetedMuscleModelImplCopyWithImpl<$Res>
    extends _$TargetedMuscleModelCopyWithImpl<$Res, _$TargetedMuscleModelImpl>
    implements _$$TargetedMuscleModelImplCopyWith<$Res> {
  __$$TargetedMuscleModelImplCopyWithImpl(
    _$TargetedMuscleModelImpl _value,
    $Res Function(_$TargetedMuscleModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TargetedMuscleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? muscle = freezed, Object? percentage = freezed}) {
    return _then(
      _$TargetedMuscleModelImpl(
        muscle: freezed == muscle
            ? _value.muscle
            : muscle // ignore: cast_nullable_to_non_nullable
                  as String?,
        percentage: freezed == percentage
            ? _value.percentage
            : percentage // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TargetedMuscleModelImpl extends _TargetedMuscleModel {
  const _$TargetedMuscleModelImpl({this.muscle, this.percentage}) : super._();

  factory _$TargetedMuscleModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TargetedMuscleModelImplFromJson(json);

  @override
  final String? muscle;
  @override
  final double? percentage;

  @override
  String toString() {
    return 'TargetedMuscleModel(muscle: $muscle, percentage: $percentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TargetedMuscleModelImpl &&
            (identical(other.muscle, muscle) || other.muscle == muscle) &&
            (identical(other.percentage, percentage) ||
                other.percentage == percentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, muscle, percentage);

  /// Create a copy of TargetedMuscleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TargetedMuscleModelImplCopyWith<_$TargetedMuscleModelImpl> get copyWith =>
      __$$TargetedMuscleModelImplCopyWithImpl<_$TargetedMuscleModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TargetedMuscleModelImplToJson(this);
  }
}

abstract class _TargetedMuscleModel extends TargetedMuscleModel {
  const factory _TargetedMuscleModel({String? muscle, double? percentage}) =
      _$TargetedMuscleModelImpl;
  const _TargetedMuscleModel._() : super._();

  factory _TargetedMuscleModel.fromJson(Map<String, dynamic> json) =
      _$TargetedMuscleModelImpl.fromJson;

  @override
  String? get muscle;
  @override
  double? get percentage;

  /// Create a copy of TargetedMuscleModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TargetedMuscleModelImplCopyWith<_$TargetedMuscleModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
