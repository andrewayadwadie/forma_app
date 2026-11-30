// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tdee_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$TdeeModel {
  int? get calories => throw _privateConstructorUsedError;
  int? get carbs => throw _privateConstructorUsedError;
  int? get protein => throw _privateConstructorUsedError;
  int? get fat => throw _privateConstructorUsedError;

  /// Create a copy of TdeeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TdeeModelCopyWith<TdeeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TdeeModelCopyWith<$Res> {
  factory $TdeeModelCopyWith(TdeeModel value, $Res Function(TdeeModel) then) =
      _$TdeeModelCopyWithImpl<$Res, TdeeModel>;
  @useResult
  $Res call({int? calories, int? carbs, int? protein, int? fat});
}

/// @nodoc
class _$TdeeModelCopyWithImpl<$Res, $Val extends TdeeModel>
    implements $TdeeModelCopyWith<$Res> {
  _$TdeeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TdeeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? calories = freezed,
    Object? carbs = freezed,
    Object? protein = freezed,
    Object? fat = freezed,
  }) {
    return _then(
      _value.copyWith(
        calories: freezed == calories
            ? _value.calories
            : calories // ignore: cast_nullable_to_non_nullable
                  as int?,
        carbs: freezed == carbs
            ? _value.carbs
            : carbs // ignore: cast_nullable_to_non_nullable
                  as int?,
        protein: freezed == protein
            ? _value.protein
            : protein // ignore: cast_nullable_to_non_nullable
                  as int?,
        fat: freezed == fat
            ? _value.fat
            : fat // ignore: cast_nullable_to_non_nullable
                  as int?,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TdeeModelImplCopyWith<$Res>
    implements $TdeeModelCopyWith<$Res> {
  factory _$$TdeeModelImplCopyWith(
    _$TdeeModelImpl value,
    $Res Function(_$TdeeModelImpl) then,
  ) = __$$TdeeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? calories, int? carbs, int? protein, int? fat});
}

/// @nodoc
class __$$TdeeModelImplCopyWithImpl<$Res>
    extends _$TdeeModelCopyWithImpl<$Res, _$TdeeModelImpl>
    implements _$$TdeeModelImplCopyWith<$Res> {
  __$$TdeeModelImplCopyWithImpl(
    _$TdeeModelImpl _value,
    $Res Function(_$TdeeModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TdeeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? calories = freezed,
    Object? carbs = freezed,
    Object? protein = freezed,
    Object? fat = freezed,
  }) {
    return _then(
      _$TdeeModelImpl(
        calories: freezed == calories
            ? _value.calories
            : calories // ignore: cast_nullable_to_non_nullable
                  as int?,
        carbs: freezed == carbs
            ? _value.carbs
            : carbs // ignore: cast_nullable_to_non_nullable
                  as int?,
        protein: freezed == protein
            ? _value.protein
            : protein // ignore: cast_nullable_to_non_nullable
                  as int?,
        fat: freezed == fat
            ? _value.fat
            : fat // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

class _$TdeeModelImpl extends _TdeeModel {
  const _$TdeeModelImpl({this.calories, this.carbs, this.protein, this.fat})
    : super._();

  @override
  final int? calories;
  @override
  final int? carbs;
  @override
  final int? protein;
  @override
  final int? fat;

  @override
  String toString() {
    return 'TdeeModel(calories: $calories, carbs: $carbs, protein: $protein, fat: $fat)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TdeeModelImpl &&
            (identical(other.calories, calories) ||
                other.calories == calories) &&
            (identical(other.carbs, carbs) || other.carbs == carbs) &&
            (identical(other.protein, protein) || other.protein == protein) &&
            (identical(other.fat, fat) || other.fat == fat));
  }

  @override
  int get hashCode => Object.hash(runtimeType, calories, carbs, protein, fat);

  /// Create a copy of TdeeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TdeeModelImplCopyWith<_$TdeeModelImpl> get copyWith =>
      __$$TdeeModelImplCopyWithImpl<_$TdeeModelImpl>(this, _$identity);
}

abstract class _TdeeModel extends TdeeModel {
  const factory _TdeeModel({
    int? calories,
    int? carbs,
    int? protein,
    int? fat,
  }) = _$TdeeModelImpl;
  const _TdeeModel._() : super._();

  @override
  int? get calories;
  @override
  int? get carbs;
  @override
  int? get protein;
  @override
  int? get fat;

  /// Create a copy of TdeeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TdeeModelImplCopyWith<_$TdeeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
