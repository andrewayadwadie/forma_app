// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_set_rest_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SetRestModel _$SetRestModelFromJson(Map<String, dynamic> json) {
  return _SetRestModel.fromJson(json);
}

/// @nodoc
mixin _$SetRestModel {
  @JsonKey(name: '_id')
  String? get id => throw _privateConstructorUsedError;
  bool get isNormalSet => throw _privateConstructorUsedError;
  bool get isRest => throw _privateConstructorUsedError;
  bool get isFinished => throw _privateConstructorUsedError;
  String? get circuitName => throw _privateConstructorUsedError;
  String? get circuitLabel => throw _privateConstructorUsedError;
  CircuitModel? get circuitModel => throw _privateConstructorUsedError;
  int? get restInSeconds => throw _privateConstructorUsedError;
  int? get currentSetNumber => throw _privateConstructorUsedError;
  int? get circuitLength => throw _privateConstructorUsedError;
  int? get circuitIndex => throw _privateConstructorUsedError;
  int? get exerciseIndex => throw _privateConstructorUsedError;
  int? get setIndex => throw _privateConstructorUsedError;

  /// Serializes this SetRestModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SetRestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SetRestModelCopyWith<SetRestModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SetRestModelCopyWith<$Res> {
  factory $SetRestModelCopyWith(
    SetRestModel value,
    $Res Function(SetRestModel) then,
  ) = _$SetRestModelCopyWithImpl<$Res, SetRestModel>;
  @useResult
  $Res call({
    @JsonKey(name: '_id') String? id,
    bool isNormalSet,
    bool isRest,
    bool isFinished,
    String? circuitName,
    String? circuitLabel,
    CircuitModel? circuitModel,
    int? restInSeconds,
    int? currentSetNumber,
    int? circuitLength,
    int? circuitIndex,
    int? exerciseIndex,
    int? setIndex,
  });

  $CircuitModelCopyWith<$Res>? get circuitModel;
}

/// @nodoc
class _$SetRestModelCopyWithImpl<$Res, $Val extends SetRestModel>
    implements $SetRestModelCopyWith<$Res> {
  _$SetRestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SetRestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? isNormalSet = null,
    Object? isRest = null,
    Object? isFinished = null,
    Object? circuitName = freezed,
    Object? circuitLabel = freezed,
    Object? circuitModel = freezed,
    Object? restInSeconds = freezed,
    Object? currentSetNumber = freezed,
    Object? circuitLength = freezed,
    Object? circuitIndex = freezed,
    Object? exerciseIndex = freezed,
    Object? setIndex = freezed,
  }) {
    return _then(
      _value.copyWith(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        isNormalSet: null == isNormalSet
            ? _value.isNormalSet
            : isNormalSet // ignore: cast_nullable_to_non_nullable
                  as bool,
        isRest: null == isRest
            ? _value.isRest
            : isRest // ignore: cast_nullable_to_non_nullable
                  as bool,
        isFinished: null == isFinished
            ? _value.isFinished
            : isFinished // ignore: cast_nullable_to_non_nullable
                  as bool,
        circuitName: freezed == circuitName
            ? _value.circuitName
            : circuitName // ignore: cast_nullable_to_non_nullable
                  as String?,
        circuitLabel: freezed == circuitLabel
            ? _value.circuitLabel
            : circuitLabel // ignore: cast_nullable_to_non_nullable
                  as String?,
        circuitModel: freezed == circuitModel
            ? _value.circuitModel
            : circuitModel // ignore: cast_nullable_to_non_nullable
                  as CircuitModel?,
        restInSeconds: freezed == restInSeconds
            ? _value.restInSeconds
            : restInSeconds // ignore: cast_nullable_to_non_nullable
                  as int?,
        currentSetNumber: freezed == currentSetNumber
            ? _value.currentSetNumber
            : currentSetNumber // ignore: cast_nullable_to_non_nullable
                  as int?,
        circuitLength: freezed == circuitLength
            ? _value.circuitLength
            : circuitLength // ignore: cast_nullable_to_non_nullable
                  as int?,
        circuitIndex: freezed == circuitIndex
            ? _value.circuitIndex
            : circuitIndex // ignore: cast_nullable_to_non_nullable
                  as int?,
        exerciseIndex: freezed == exerciseIndex
            ? _value.exerciseIndex
            : exerciseIndex // ignore: cast_nullable_to_non_nullable
                  as int?,
        setIndex: freezed == setIndex
            ? _value.setIndex
            : setIndex // ignore: cast_nullable_to_non_nullable
                  as int?,
      ) as $Val,
    );
  }

  /// Create a copy of SetRestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CircuitModelCopyWith<$Res>? get circuitModel {
    if (_value.circuitModel == null) {
      return null;
    }

    return $CircuitModelCopyWith<$Res>(_value.circuitModel!, (value) {
      return _then(_value.copyWith(circuitModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SetRestModelImplCopyWith<$Res>
    implements $SetRestModelCopyWith<$Res> {
  factory _$$SetRestModelImplCopyWith(
    _$SetRestModelImpl value,
    $Res Function(_$SetRestModelImpl) then,
  ) = __$$SetRestModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: '_id') String? id,
    bool isNormalSet,
    bool isRest,
    bool isFinished,
    String? circuitName,
    String? circuitLabel,
    CircuitModel? circuitModel,
    int? restInSeconds,
    int? currentSetNumber,
    int? circuitLength,
    int? circuitIndex,
    int? exerciseIndex,
    int? setIndex,
  });

  @override
  $CircuitModelCopyWith<$Res>? get circuitModel;
}

/// @nodoc
class __$$SetRestModelImplCopyWithImpl<$Res>
    extends _$SetRestModelCopyWithImpl<$Res, _$SetRestModelImpl>
    implements _$$SetRestModelImplCopyWith<$Res> {
  __$$SetRestModelImplCopyWithImpl(
    _$SetRestModelImpl _value,
    $Res Function(_$SetRestModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SetRestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? isNormalSet = null,
    Object? isRest = null,
    Object? isFinished = null,
    Object? circuitName = freezed,
    Object? circuitLabel = freezed,
    Object? circuitModel = freezed,
    Object? restInSeconds = freezed,
    Object? currentSetNumber = freezed,
    Object? circuitLength = freezed,
    Object? circuitIndex = freezed,
    Object? exerciseIndex = freezed,
    Object? setIndex = freezed,
  }) {
    return _then(
      _$SetRestModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        isNormalSet: null == isNormalSet
            ? _value.isNormalSet
            : isNormalSet // ignore: cast_nullable_to_non_nullable
                  as bool,
        isRest: null == isRest
            ? _value.isRest
            : isRest // ignore: cast_nullable_to_non_nullable
                  as bool,
        isFinished: null == isFinished
            ? _value.isFinished
            : isFinished // ignore: cast_nullable_to_non_nullable
                  as bool,
        circuitName: freezed == circuitName
            ? _value.circuitName
            : circuitName // ignore: cast_nullable_to_non_nullable
                  as String?,
        circuitLabel: freezed == circuitLabel
            ? _value.circuitLabel
            : circuitLabel // ignore: cast_nullable_to_non_nullable
                  as String?,
        circuitModel: freezed == circuitModel
            ? _value.circuitModel
            : circuitModel // ignore: cast_nullable_to_non_nullable
                  as CircuitModel?,
        restInSeconds: freezed == restInSeconds
            ? _value.restInSeconds
            : restInSeconds // ignore: cast_nullable_to_non_nullable
                  as int?,
        currentSetNumber: freezed == currentSetNumber
            ? _value.currentSetNumber
            : currentSetNumber // ignore: cast_nullable_to_non_nullable
                  as int?,
        circuitLength: freezed == circuitLength
            ? _value.circuitLength
            : circuitLength // ignore: cast_nullable_to_non_nullable
                  as int?,
        circuitIndex: freezed == circuitIndex
            ? _value.circuitIndex
            : circuitIndex // ignore: cast_nullable_to_non_nullable
                  as int?,
        exerciseIndex: freezed == exerciseIndex
            ? _value.exerciseIndex
            : exerciseIndex // ignore: cast_nullable_to_non_nullable
                  as int?,
        setIndex: freezed == setIndex
            ? _value.setIndex
            : setIndex // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SetRestModelImpl extends _SetRestModel {
  const _$SetRestModelImpl({
    @JsonKey(name: '_id') this.id,
    this.isNormalSet = true,
    this.isRest = true,
    this.isFinished = false,
    this.circuitName,
    this.circuitLabel,
    this.circuitModel,
    this.restInSeconds,
    this.currentSetNumber,
    this.circuitLength,
    this.circuitIndex,
    this.exerciseIndex,
    this.setIndex,
  }) : super._();

  factory _$SetRestModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SetRestModelImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String? id;
  @override
  @JsonKey()
  final bool isNormalSet;
  @override
  @JsonKey()
  final bool isRest;
  @override
  @JsonKey()
  final bool isFinished;
  @override
  final String? circuitName;
  @override
  final String? circuitLabel;
  @override
  final CircuitModel? circuitModel;
  @override
  final int? restInSeconds;
  @override
  final int? currentSetNumber;
  @override
  final int? circuitLength;
  @override
  final int? circuitIndex;
  @override
  final int? exerciseIndex;
  @override
  final int? setIndex;

  @override
  String toString() {
    return 'SetRestModel(id: $id, isNormalSet: $isNormalSet, isRest: $isRest, isFinished: $isFinished, circuitName: $circuitName, circuitLabel: $circuitLabel, circuitModel: $circuitModel, restInSeconds: $restInSeconds, currentSetNumber: $currentSetNumber, circuitLength: $circuitLength, circuitIndex: $circuitIndex, exerciseIndex: $exerciseIndex, setIndex: $setIndex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetRestModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.isNormalSet, isNormalSet) ||
                other.isNormalSet == isNormalSet) &&
            (identical(other.isRest, isRest) || other.isRest == isRest) &&
            (identical(other.isFinished, isFinished) ||
                other.isFinished == isFinished) &&
            (identical(other.circuitName, circuitName) ||
                other.circuitName == circuitName) &&
            (identical(other.circuitLabel, circuitLabel) ||
                other.circuitLabel == circuitLabel) &&
            (identical(other.circuitModel, circuitModel) ||
                other.circuitModel == circuitModel) &&
            (identical(other.restInSeconds, restInSeconds) ||
                other.restInSeconds == restInSeconds) &&
            (identical(other.currentSetNumber, currentSetNumber) ||
                other.currentSetNumber == currentSetNumber) &&
            (identical(other.circuitLength, circuitLength) ||
                other.circuitLength == circuitLength) &&
            (identical(other.circuitIndex, circuitIndex) ||
                other.circuitIndex == circuitIndex) &&
            (identical(other.exerciseIndex, exerciseIndex) ||
                other.exerciseIndex == exerciseIndex) &&
            (identical(other.setIndex, setIndex) ||
                other.setIndex == setIndex));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    isNormalSet,
    isRest,
    isFinished,
    circuitName,
    circuitLabel,
    circuitModel,
    restInSeconds,
    currentSetNumber,
    circuitLength,
    circuitIndex,
    exerciseIndex,
    setIndex,
  );

  /// Create a copy of SetRestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetRestModelImplCopyWith<_$SetRestModelImpl> get copyWith =>
      __$$SetRestModelImplCopyWithImpl<_$SetRestModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SetRestModelImplToJson(this);
  }
}

abstract class _SetRestModel extends SetRestModel {
  const factory _SetRestModel({
    @JsonKey(name: '_id') String? id,
    bool isNormalSet,
    bool isRest,
    bool isFinished,
    String? circuitName,
    String? circuitLabel,
    CircuitModel? circuitModel,
    int? restInSeconds,
    int? currentSetNumber,
    int? circuitLength,
    int? circuitIndex,
    int? exerciseIndex,
    int? setIndex,
  }) = _$SetRestModelImpl;
  const _SetRestModel._() : super._();

  factory _SetRestModel.fromJson(Map<String, dynamic> json) =
      _$SetRestModelImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String? get id;
  @override
  bool get isNormalSet;
  @override
  bool get isRest;
  @override
  bool get isFinished;
  @override
  String? get circuitName;
  @override
  String? get circuitLabel;
  @override
  CircuitModel? get circuitModel;
  @override
  int? get restInSeconds;
  @override
  int? get currentSetNumber;
  @override
  int? get circuitLength;
  @override
  int? get circuitIndex;
  @override
  int? get exerciseIndex;
  @override
  int? get setIndex;

  /// Create a copy of SetRestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetRestModelImplCopyWith<_$SetRestModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
