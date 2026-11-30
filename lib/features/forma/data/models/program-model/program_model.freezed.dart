// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'program_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ProgramModel _$ProgramModelFromJson(Map<String, dynamic> json) {
  return _ProgramModel.fromJson(json);
}

/// @nodoc
mixin _$ProgramModel {
  @HiveField(0)
  @JsonKey(name: "_id")
  String? get id => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get image => throw _privateConstructorUsedError;
  @HiveField(2)
  String? get gymVideo => throw _privateConstructorUsedError;
  @HiveField(3)
  String? get homeVideo => throw _privateConstructorUsedError;
  @HiveField(4)
  String? get description => throw _privateConstructorUsedError;
  @HiveField(5)
  String? get activeParts => throw _privateConstructorUsedError;
  @HiveField(6)
  String? get faqs => throw _privateConstructorUsedError;
  String? get duration => throw _privateConstructorUsedError;
  int? get daysPerWeek => throw _privateConstructorUsedError;
  @HiveField(7)
  double? get price => throw _privateConstructorUsedError;
  @HiveField(8)
  String? get name => throw _privateConstructorUsedError;
  @HiveField(9)
  int? get numberOfWeeks => throw _privateConstructorUsedError;
  @HiveField(10)
  List<TargetedMuscleModel> get targetedMuscles =>
      throw _privateConstructorUsedError;
  WorkoutModel? get workout => throw _privateConstructorUsedError;

  /// Serializes this ProgramModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProgramModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProgramModelCopyWith<ProgramModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProgramModelCopyWith<$Res> {
  factory $ProgramModelCopyWith(
    ProgramModel value,
    $Res Function(ProgramModel) then,
  ) = _$ProgramModelCopyWithImpl<$Res, ProgramModel>;
  @useResult
  $Res call({
    @HiveField(0) @JsonKey(name: "_id") String? id,
    @HiveField(1) String? image,
    @HiveField(2) String? gymVideo,
    @HiveField(3) String? homeVideo,
    @HiveField(4) String? description,
    @HiveField(5) String? activeParts,
    @HiveField(6) String? faqs,
    String? duration,
    int? daysPerWeek,
    @HiveField(7) double? price,
    @HiveField(8) String? name,
    @HiveField(9) int? numberOfWeeks,
    @HiveField(10) List<TargetedMuscleModel> targetedMuscles,
    WorkoutModel? workout,
  });

  $WorkoutModelCopyWith<$Res>? get workout;
}

/// @nodoc
class _$ProgramModelCopyWithImpl<$Res, $Val extends ProgramModel>
    implements $ProgramModelCopyWith<$Res> {
  _$ProgramModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProgramModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? image = freezed,
    Object? gymVideo = freezed,
    Object? homeVideo = freezed,
    Object? description = freezed,
    Object? activeParts = freezed,
    Object? faqs = freezed,
    Object? duration = freezed,
    Object? daysPerWeek = freezed,
    Object? price = freezed,
    Object? name = freezed,
    Object? numberOfWeeks = freezed,
    Object? targetedMuscles = null,
    Object? workout = freezed,
  }) {
    return _then(
      _value.copyWith(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        gymVideo: freezed == gymVideo
            ? _value.gymVideo
            : gymVideo // ignore: cast_nullable_to_non_nullable
                  as String?,
        homeVideo: freezed == homeVideo
            ? _value.homeVideo
            : homeVideo // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        activeParts: freezed == activeParts
            ? _value.activeParts
            : activeParts // ignore: cast_nullable_to_non_nullable
                  as String?,
        faqs: freezed == faqs
            ? _value.faqs
            : faqs // ignore: cast_nullable_to_non_nullable
                  as String?,
        duration: freezed == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String?,
        daysPerWeek: freezed == daysPerWeek
            ? _value.daysPerWeek
            : daysPerWeek // ignore: cast_nullable_to_non_nullable
                  as int?,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        numberOfWeeks: freezed == numberOfWeeks
            ? _value.numberOfWeeks
            : numberOfWeeks // ignore: cast_nullable_to_non_nullable
                  as int?,
        targetedMuscles: null == targetedMuscles
            ? _value.targetedMuscles
            : targetedMuscles // ignore: cast_nullable_to_non_nullable
                  as List<TargetedMuscleModel>,
        workout: freezed == workout
            ? _value.workout
            : workout // ignore: cast_nullable_to_non_nullable
                  as WorkoutModel?,
      ) as $Val,
    );
  }

  /// Create a copy of ProgramModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WorkoutModelCopyWith<$Res>? get workout {
    if (_value.workout == null) {
      return null;
    }

    return $WorkoutModelCopyWith<$Res>(_value.workout!, (value) {
      return _then(_value.copyWith(workout: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProgramModelImplCopyWith<$Res>
    implements $ProgramModelCopyWith<$Res> {
  factory _$$ProgramModelImplCopyWith(
    _$ProgramModelImpl value,
    $Res Function(_$ProgramModelImpl) then,
  ) = __$$ProgramModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @HiveField(0) @JsonKey(name: "_id") String? id,
    @HiveField(1) String? image,
    @HiveField(2) String? gymVideo,
    @HiveField(3) String? homeVideo,
    @HiveField(4) String? description,
    @HiveField(5) String? activeParts,
    @HiveField(6) String? faqs,
    String? duration,
    int? daysPerWeek,
    @HiveField(7) double? price,
    @HiveField(8) String? name,
    @HiveField(9) int? numberOfWeeks,
    @HiveField(10) List<TargetedMuscleModel> targetedMuscles,
    WorkoutModel? workout,
  });

  @override
  $WorkoutModelCopyWith<$Res>? get workout;
}

/// @nodoc
class __$$ProgramModelImplCopyWithImpl<$Res>
    extends _$ProgramModelCopyWithImpl<$Res, _$ProgramModelImpl>
    implements _$$ProgramModelImplCopyWith<$Res> {
  __$$ProgramModelImplCopyWithImpl(
    _$ProgramModelImpl _value,
    $Res Function(_$ProgramModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProgramModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? image = freezed,
    Object? gymVideo = freezed,
    Object? homeVideo = freezed,
    Object? description = freezed,
    Object? activeParts = freezed,
    Object? faqs = freezed,
    Object? duration = freezed,
    Object? daysPerWeek = freezed,
    Object? price = freezed,
    Object? name = freezed,
    Object? numberOfWeeks = freezed,
    Object? targetedMuscles = null,
    Object? workout = freezed,
  }) {
    return _then(
      _$ProgramModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        gymVideo: freezed == gymVideo
            ? _value.gymVideo
            : gymVideo // ignore: cast_nullable_to_non_nullable
                  as String?,
        homeVideo: freezed == homeVideo
            ? _value.homeVideo
            : homeVideo // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        activeParts: freezed == activeParts
            ? _value.activeParts
            : activeParts // ignore: cast_nullable_to_non_nullable
                  as String?,
        faqs: freezed == faqs
            ? _value.faqs
            : faqs // ignore: cast_nullable_to_non_nullable
                  as String?,
        duration: freezed == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String?,
        daysPerWeek: freezed == daysPerWeek
            ? _value.daysPerWeek
            : daysPerWeek // ignore: cast_nullable_to_non_nullable
                  as int?,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        numberOfWeeks: freezed == numberOfWeeks
            ? _value.numberOfWeeks
            : numberOfWeeks // ignore: cast_nullable_to_non_nullable
                  as int?,
        targetedMuscles: null == targetedMuscles
            ? _value._targetedMuscles
            : targetedMuscles // ignore: cast_nullable_to_non_nullable
                  as List<TargetedMuscleModel>,
        workout: freezed == workout
            ? _value.workout
            : workout // ignore: cast_nullable_to_non_nullable
                  as WorkoutModel?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProgramModelImpl extends _ProgramModel {
  const _$ProgramModelImpl({
    @HiveField(0) @JsonKey(name: "_id") this.id,
    @HiveField(1) this.image,
    @HiveField(2) this.gymVideo,
    @HiveField(3) this.homeVideo,
    @HiveField(4) this.description,
    @HiveField(5) this.activeParts,
    @HiveField(6) this.faqs,
    this.duration,
    this.daysPerWeek,
    @HiveField(7) this.price,
    @HiveField(8) this.name,
    @HiveField(9) this.numberOfWeeks,
    @HiveField(10) List<TargetedMuscleModel> targetedMuscles = const [],
    this.workout,
  }) : _targetedMuscles = targetedMuscles,
       super._();

  factory _$ProgramModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProgramModelImplFromJson(json);

  @override
  @HiveField(0)
  @JsonKey(name: "_id")
  final String? id;
  @override
  @HiveField(1)
  final String? image;
  @override
  @HiveField(2)
  final String? gymVideo;
  @override
  @HiveField(3)
  final String? homeVideo;
  @override
  @HiveField(4)
  final String? description;
  @override
  @HiveField(5)
  final String? activeParts;
  @override
  @HiveField(6)
  final String? faqs;
  @override
  final String? duration;
  @override
  final int? daysPerWeek;
  @override
  @HiveField(7)
  final double? price;
  @override
  @HiveField(8)
  final String? name;
  @override
  @HiveField(9)
  final int? numberOfWeeks;
  final List<TargetedMuscleModel> _targetedMuscles;
  @override
  @JsonKey()
  @HiveField(10)
  List<TargetedMuscleModel> get targetedMuscles {
    if (_targetedMuscles is EqualUnmodifiableListView) return _targetedMuscles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_targetedMuscles);
  }

  @override
  final WorkoutModel? workout;

  @override
  String toString() {
    return 'ProgramModel(id: $id, image: $image, gymVideo: $gymVideo, homeVideo: $homeVideo, description: $description, activeParts: $activeParts, faqs: $faqs, duration: $duration, daysPerWeek: $daysPerWeek, price: $price, name: $name, numberOfWeeks: $numberOfWeeks, targetedMuscles: $targetedMuscles, workout: $workout)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProgramModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.gymVideo, gymVideo) ||
                other.gymVideo == gymVideo) &&
            (identical(other.homeVideo, homeVideo) ||
                other.homeVideo == homeVideo) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.activeParts, activeParts) ||
                other.activeParts == activeParts) &&
            (identical(other.faqs, faqs) || other.faqs == faqs) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.daysPerWeek, daysPerWeek) ||
                other.daysPerWeek == daysPerWeek) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.numberOfWeeks, numberOfWeeks) ||
                other.numberOfWeeks == numberOfWeeks) &&
            const DeepCollectionEquality().equals(
              other._targetedMuscles,
              _targetedMuscles,
            ) &&
            (identical(other.workout, workout) || other.workout == workout));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    image,
    gymVideo,
    homeVideo,
    description,
    activeParts,
    faqs,
    duration,
    daysPerWeek,
    price,
    name,
    numberOfWeeks,
    const DeepCollectionEquality().hash(_targetedMuscles),
    workout,
  );

  /// Create a copy of ProgramModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProgramModelImplCopyWith<_$ProgramModelImpl> get copyWith =>
      __$$ProgramModelImplCopyWithImpl<_$ProgramModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProgramModelImplToJson(this);
  }
}

abstract class _ProgramModel extends ProgramModel {
  const factory _ProgramModel({
    @HiveField(0) @JsonKey(name: "_id") String? id,
    @HiveField(1) String? image,
    @HiveField(2) String? gymVideo,
    @HiveField(3) String? homeVideo,
    @HiveField(4) String? description,
    @HiveField(5) String? activeParts,
    @HiveField(6) String? faqs,
    String? duration,
    int? daysPerWeek,
    @HiveField(7) double? price,
    @HiveField(8) String? name,
    @HiveField(9) int? numberOfWeeks,
    @HiveField(10) List<TargetedMuscleModel> targetedMuscles,
    WorkoutModel? workout,
  }) = _$ProgramModelImpl;
  const _ProgramModel._() : super._();

  factory _ProgramModel.fromJson(Map<String, dynamic> json) =
      _$ProgramModelImpl.fromJson;

  @override
  @HiveField(0)
  @JsonKey(name: "_id")
  String? get id;
  @override
  @HiveField(1)
  String? get image;
  @override
  @HiveField(2)
  String? get gymVideo;
  @override
  @HiveField(3)
  String? get homeVideo;
  @override
  @HiveField(4)
  String? get description;
  @override
  @HiveField(5)
  String? get activeParts;
  @override
  @HiveField(6)
  String? get faqs;
  @override
  String? get duration;
  @override
  int? get daysPerWeek;
  @override
  @HiveField(7)
  double? get price;
  @override
  @HiveField(8)
  String? get name;
  @override
  @HiveField(9)
  int? get numberOfWeeks;
  @override
  @HiveField(10)
  List<TargetedMuscleModel> get targetedMuscles;
  @override
  WorkoutModel? get workout;

  /// Create a copy of ProgramModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProgramModelImplCopyWith<_$ProgramModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
