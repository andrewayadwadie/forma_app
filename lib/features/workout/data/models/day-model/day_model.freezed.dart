// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'day_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DayModel _$DayModelFromJson(Map<String, dynamic> json) {
  return _DayModel.fromJson(json);
}

/// @nodoc
mixin _$DayModel {
  @HiveField(0)
  @JsonKey(name: "_id")
  String? get id => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get image => throw _privateConstructorUsedError;
  @HiveField(2)
  String? get video => throw _privateConstructorUsedError;
  @HiveField(3)
  String? get overview => throw _privateConstructorUsedError;
  @HiveField(4)
  int? get durationInMinutes => throw _privateConstructorUsedError;
  @HiveField(5)
  int? get numberOfSets => throw _privateConstructorUsedError;
  @HiveField(6)
  List<String> get targetedMuscles => throw _privateConstructorUsedError;
  @HiveField(7)
  List<NoteModel> get notes => throw _privateConstructorUsedError;
  @HiveField(8)
  List<CircuitModel> get circuits => throw _privateConstructorUsedError;
  @HiveField(9)
  int? get number => throw _privateConstructorUsedError;
  @HiveField(10)
  String? get name => throw _privateConstructorUsedError;

  /// Serializes this DayModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DayModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DayModelCopyWith<DayModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DayModelCopyWith<$Res> {
  factory $DayModelCopyWith(DayModel value, $Res Function(DayModel) then) =
      _$DayModelCopyWithImpl<$Res, DayModel>;
  @useResult
  $Res call({
    @HiveField(0) @JsonKey(name: "_id") String? id,
    @HiveField(1) String? image,
    @HiveField(2) String? video,
    @HiveField(3) String? overview,
    @HiveField(4) int? durationInMinutes,
    @HiveField(5) int? numberOfSets,
    @HiveField(6) List<String> targetedMuscles,
    @HiveField(7) List<NoteModel> notes,
    @HiveField(8) List<CircuitModel> circuits,
    @HiveField(9) int? number,
    @HiveField(10) String? name,
  });
}

/// @nodoc
class _$DayModelCopyWithImpl<$Res, $Val extends DayModel>
    implements $DayModelCopyWith<$Res> {
  _$DayModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DayModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? image = freezed,
    Object? video = freezed,
    Object? overview = freezed,
    Object? durationInMinutes = freezed,
    Object? numberOfSets = freezed,
    Object? targetedMuscles = null,
    Object? notes = null,
    Object? circuits = null,
    Object? number = freezed,
    Object? name = freezed,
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
        video: freezed == video
            ? _value.video
            : video // ignore: cast_nullable_to_non_nullable
                  as String?,
        overview: freezed == overview
            ? _value.overview
            : overview // ignore: cast_nullable_to_non_nullable
                  as String?,
        durationInMinutes: freezed == durationInMinutes
            ? _value.durationInMinutes
            : durationInMinutes // ignore: cast_nullable_to_non_nullable
                  as int?,
        numberOfSets: freezed == numberOfSets
            ? _value.numberOfSets
            : numberOfSets // ignore: cast_nullable_to_non_nullable
                  as int?,
        targetedMuscles: null == targetedMuscles
            ? _value.targetedMuscles
            : targetedMuscles // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as List<NoteModel>,
        circuits: null == circuits
            ? _value.circuits
            : circuits // ignore: cast_nullable_to_non_nullable
                  as List<CircuitModel>,
        number: freezed == number
            ? _value.number
            : number // ignore: cast_nullable_to_non_nullable
                  as int?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DayModelImplCopyWith<$Res>
    implements $DayModelCopyWith<$Res> {
  factory _$$DayModelImplCopyWith(
    _$DayModelImpl value,
    $Res Function(_$DayModelImpl) then,
  ) = __$$DayModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @HiveField(0) @JsonKey(name: "_id") String? id,
    @HiveField(1) String? image,
    @HiveField(2) String? video,
    @HiveField(3) String? overview,
    @HiveField(4) int? durationInMinutes,
    @HiveField(5) int? numberOfSets,
    @HiveField(6) List<String> targetedMuscles,
    @HiveField(7) List<NoteModel> notes,
    @HiveField(8) List<CircuitModel> circuits,
    @HiveField(9) int? number,
    @HiveField(10) String? name,
  });
}

/// @nodoc
class __$$DayModelImplCopyWithImpl<$Res>
    extends _$DayModelCopyWithImpl<$Res, _$DayModelImpl>
    implements _$$DayModelImplCopyWith<$Res> {
  __$$DayModelImplCopyWithImpl(
    _$DayModelImpl _value,
    $Res Function(_$DayModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DayModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? image = freezed,
    Object? video = freezed,
    Object? overview = freezed,
    Object? durationInMinutes = freezed,
    Object? numberOfSets = freezed,
    Object? targetedMuscles = null,
    Object? notes = null,
    Object? circuits = null,
    Object? number = freezed,
    Object? name = freezed,
  }) {
    return _then(
      _$DayModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        video: freezed == video
            ? _value.video
            : video // ignore: cast_nullable_to_non_nullable
                  as String?,
        overview: freezed == overview
            ? _value.overview
            : overview // ignore: cast_nullable_to_non_nullable
                  as String?,
        durationInMinutes: freezed == durationInMinutes
            ? _value.durationInMinutes
            : durationInMinutes // ignore: cast_nullable_to_non_nullable
                  as int?,
        numberOfSets: freezed == numberOfSets
            ? _value.numberOfSets
            : numberOfSets // ignore: cast_nullable_to_non_nullable
                  as int?,
        targetedMuscles: null == targetedMuscles
            ? _value._targetedMuscles
            : targetedMuscles // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        notes: null == notes
            ? _value._notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as List<NoteModel>,
        circuits: null == circuits
            ? _value._circuits
            : circuits // ignore: cast_nullable_to_non_nullable
                  as List<CircuitModel>,
        number: freezed == number
            ? _value.number
            : number // ignore: cast_nullable_to_non_nullable
                  as int?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DayModelImpl extends _DayModel {
  const _$DayModelImpl({
    @HiveField(0) @JsonKey(name: "_id") this.id,
    @HiveField(1) this.image,
    @HiveField(2) this.video,
    @HiveField(3) this.overview,
    @HiveField(4) this.durationInMinutes,
    @HiveField(5) this.numberOfSets,
    @HiveField(6) List<String> targetedMuscles = const [],
    @HiveField(7) List<NoteModel> notes = const [],
    @HiveField(8) List<CircuitModel> circuits = const [],
    @HiveField(9) this.number,
    @HiveField(10) this.name,
  }) : _targetedMuscles = targetedMuscles,
       _notes = notes,
       _circuits = circuits,
       super._();

  factory _$DayModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DayModelImplFromJson(json);

  @override
  @HiveField(0)
  @JsonKey(name: "_id")
  final String? id;
  @override
  @HiveField(1)
  final String? image;
  @override
  @HiveField(2)
  final String? video;
  @override
  @HiveField(3)
  final String? overview;
  @override
  @HiveField(4)
  final int? durationInMinutes;
  @override
  @HiveField(5)
  final int? numberOfSets;
  final List<String> _targetedMuscles;
  @override
  @JsonKey()
  @HiveField(6)
  List<String> get targetedMuscles {
    if (_targetedMuscles is EqualUnmodifiableListView) return _targetedMuscles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_targetedMuscles);
  }

  final List<NoteModel> _notes;
  @override
  @JsonKey()
  @HiveField(7)
  List<NoteModel> get notes {
    if (_notes is EqualUnmodifiableListView) return _notes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_notes);
  }

  final List<CircuitModel> _circuits;
  @override
  @JsonKey()
  @HiveField(8)
  List<CircuitModel> get circuits {
    if (_circuits is EqualUnmodifiableListView) return _circuits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_circuits);
  }

  @override
  @HiveField(9)
  final int? number;
  @override
  @HiveField(10)
  final String? name;

  @override
  String toString() {
    return 'DayModel(id: $id, image: $image, video: $video, overview: $overview, durationInMinutes: $durationInMinutes, numberOfSets: $numberOfSets, targetedMuscles: $targetedMuscles, notes: $notes, circuits: $circuits, number: $number, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DayModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.video, video) || other.video == video) &&
            (identical(other.overview, overview) ||
                other.overview == overview) &&
            (identical(other.durationInMinutes, durationInMinutes) ||
                other.durationInMinutes == durationInMinutes) &&
            (identical(other.numberOfSets, numberOfSets) ||
                other.numberOfSets == numberOfSets) &&
            const DeepCollectionEquality().equals(
              other._targetedMuscles,
              _targetedMuscles,
            ) &&
            const DeepCollectionEquality().equals(other._notes, _notes) &&
            const DeepCollectionEquality().equals(other._circuits, _circuits) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    image,
    video,
    overview,
    durationInMinutes,
    numberOfSets,
    const DeepCollectionEquality().hash(_targetedMuscles),
    const DeepCollectionEquality().hash(_notes),
    const DeepCollectionEquality().hash(_circuits),
    number,
    name,
  );

  /// Create a copy of DayModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DayModelImplCopyWith<_$DayModelImpl> get copyWith =>
      __$$DayModelImplCopyWithImpl<_$DayModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DayModelImplToJson(this);
  }
}

abstract class _DayModel extends DayModel {
  const factory _DayModel({
    @HiveField(0) @JsonKey(name: "_id") String? id,
    @HiveField(1) String? image,
    @HiveField(2) String? video,
    @HiveField(3) String? overview,
    @HiveField(4) int? durationInMinutes,
    @HiveField(5) int? numberOfSets,
    @HiveField(6) List<String> targetedMuscles,
    @HiveField(7) List<NoteModel> notes,
    @HiveField(8) List<CircuitModel> circuits,
    @HiveField(9) int? number,
    @HiveField(10) String? name,
  }) = _$DayModelImpl;
  const _DayModel._() : super._();

  factory _DayModel.fromJson(Map<String, dynamic> json) =
      _$DayModelImpl.fromJson;

  @override
  @HiveField(0)
  @JsonKey(name: "_id")
  String? get id;
  @override
  @HiveField(1)
  String? get image;
  @override
  @HiveField(2)
  String? get video;
  @override
  @HiveField(3)
  String? get overview;
  @override
  @HiveField(4)
  int? get durationInMinutes;
  @override
  @HiveField(5)
  int? get numberOfSets;
  @override
  @HiveField(6)
  List<String> get targetedMuscles;
  @override
  @HiveField(7)
  List<NoteModel> get notes;
  @override
  @HiveField(8)
  List<CircuitModel> get circuits;
  @override
  @HiveField(9)
  int? get number;
  @override
  @HiveField(10)
  String? get name;

  /// Create a copy of DayModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DayModelImplCopyWith<_$DayModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
