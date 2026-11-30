// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exercise_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ExerciseModel _$ExerciseModelFromJson(Map<String, dynamic> json) {
  return _ExerciseModel.fromJson(json);
}

/// @nodoc
mixin _$ExerciseModel {
  @HiveField(0)
  @JsonKey(name: "_id")
  String? get id => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get name => throw _privateConstructorUsedError;
  @HiveField(2)
  String? get description => throw _privateConstructorUsedError;
  @HiveField(3)
  String? get video => throw _privateConstructorUsedError;
  @HiveField(4)
  List<int> get sets => throw _privateConstructorUsedError;
  @HiveField(5)
  int? get restInSeconds => throw _privateConstructorUsedError;
  @HiveField(6)
  String? get createdAt => throw _privateConstructorUsedError;
  @HiveField(7)
  String? get updatedAt => throw _privateConstructorUsedError;
  @HiveField(8)
  String? get image => throw _privateConstructorUsedError;
  @HiveField(9)
  List<String> get instructions => throw _privateConstructorUsedError;

  /// Serializes this ExerciseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExerciseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExerciseModelCopyWith<ExerciseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExerciseModelCopyWith<$Res> {
  factory $ExerciseModelCopyWith(
    ExerciseModel value,
    $Res Function(ExerciseModel) then,
  ) = _$ExerciseModelCopyWithImpl<$Res, ExerciseModel>;
  @useResult
  $Res call({
    @HiveField(0) @JsonKey(name: "_id") String? id,
    @HiveField(1) String? name,
    @HiveField(2) String? description,
    @HiveField(3) String? video,
    @HiveField(4) List<int> sets,
    @HiveField(5) int? restInSeconds,
    @HiveField(6) String? createdAt,
    @HiveField(7) String? updatedAt,
    @HiveField(8) String? image,
    @HiveField(9) List<String> instructions,
  });
}

/// @nodoc
class _$ExerciseModelCopyWithImpl<$Res, $Val extends ExerciseModel>
    implements $ExerciseModelCopyWith<$Res> {
  _$ExerciseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExerciseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? description = freezed,
    Object? video = freezed,
    Object? sets = null,
    Object? restInSeconds = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? image = freezed,
    Object? instructions = null,
  }) {
    return _then(
      _value.copyWith(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        video: freezed == video
            ? _value.video
            : video // ignore: cast_nullable_to_non_nullable
                  as String?,
        sets: null == sets
            ? _value.sets
            : sets // ignore: cast_nullable_to_non_nullable
                  as List<int>,
        restInSeconds: freezed == restInSeconds
            ? _value.restInSeconds
            : restInSeconds // ignore: cast_nullable_to_non_nullable
                  as int?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        instructions: null == instructions
            ? _value.instructions
            : instructions // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExerciseModelImplCopyWith<$Res>
    implements $ExerciseModelCopyWith<$Res> {
  factory _$$ExerciseModelImplCopyWith(
    _$ExerciseModelImpl value,
    $Res Function(_$ExerciseModelImpl) then,
  ) = __$$ExerciseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @HiveField(0) @JsonKey(name: "_id") String? id,
    @HiveField(1) String? name,
    @HiveField(2) String? description,
    @HiveField(3) String? video,
    @HiveField(4) List<int> sets,
    @HiveField(5) int? restInSeconds,
    @HiveField(6) String? createdAt,
    @HiveField(7) String? updatedAt,
    @HiveField(8) String? image,
    @HiveField(9) List<String> instructions,
  });
}

/// @nodoc
class __$$ExerciseModelImplCopyWithImpl<$Res>
    extends _$ExerciseModelCopyWithImpl<$Res, _$ExerciseModelImpl>
    implements _$$ExerciseModelImplCopyWith<$Res> {
  __$$ExerciseModelImplCopyWithImpl(
    _$ExerciseModelImpl _value,
    $Res Function(_$ExerciseModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExerciseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? description = freezed,
    Object? video = freezed,
    Object? sets = null,
    Object? restInSeconds = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? image = freezed,
    Object? instructions = null,
  }) {
    return _then(
      _$ExerciseModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        video: freezed == video
            ? _value.video
            : video // ignore: cast_nullable_to_non_nullable
                  as String?,
        sets: null == sets
            ? _value._sets
            : sets // ignore: cast_nullable_to_non_nullable
                  as List<int>,
        restInSeconds: freezed == restInSeconds
            ? _value.restInSeconds
            : restInSeconds // ignore: cast_nullable_to_non_nullable
                  as int?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        instructions: null == instructions
            ? _value._instructions
            : instructions // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExerciseModelImpl extends _ExerciseModel {
  const _$ExerciseModelImpl({
    @HiveField(0) @JsonKey(name: "_id") this.id,
    @HiveField(1) this.name,
    @HiveField(2) this.description,
    @HiveField(3) this.video,
    @HiveField(4) List<int> sets = const [],
    @HiveField(5) this.restInSeconds,
    @HiveField(6) this.createdAt = "created_at",
    @HiveField(7) this.updatedAt = "updated_at",
    @HiveField(8) this.image,
    @HiveField(9) List<String> instructions = const [],
  }) : _sets = sets,
       _instructions = instructions,
       super._();

  factory _$ExerciseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExerciseModelImplFromJson(json);

  @override
  @HiveField(0)
  @JsonKey(name: "_id")
  final String? id;
  @override
  @HiveField(1)
  final String? name;
  @override
  @HiveField(2)
  final String? description;
  @override
  @HiveField(3)
  final String? video;
  final List<int> _sets;
  @override
  @JsonKey()
  @HiveField(4)
  List<int> get sets {
    if (_sets is EqualUnmodifiableListView) return _sets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sets);
  }

  @override
  @HiveField(5)
  final int? restInSeconds;
  @override
  @JsonKey()
  @HiveField(6)
  final String? createdAt;
  @override
  @JsonKey()
  @HiveField(7)
  final String? updatedAt;
  @override
  @HiveField(8)
  final String? image;
  final List<String> _instructions;
  @override
  @JsonKey()
  @HiveField(9)
  List<String> get instructions {
    if (_instructions is EqualUnmodifiableListView) return _instructions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_instructions);
  }

  @override
  String toString() {
    return 'ExerciseModel(id: $id, name: $name, description: $description, video: $video, sets: $sets, restInSeconds: $restInSeconds, createdAt: $createdAt, updatedAt: $updatedAt, image: $image, instructions: $instructions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExerciseModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.video, video) || other.video == video) &&
            const DeepCollectionEquality().equals(other._sets, _sets) &&
            (identical(other.restInSeconds, restInSeconds) ||
                other.restInSeconds == restInSeconds) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.image, image) || other.image == image) &&
            const DeepCollectionEquality().equals(
              other._instructions,
              _instructions,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    video,
    const DeepCollectionEquality().hash(_sets),
    restInSeconds,
    createdAt,
    updatedAt,
    image,
    const DeepCollectionEquality().hash(_instructions),
  );

  /// Create a copy of ExerciseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExerciseModelImplCopyWith<_$ExerciseModelImpl> get copyWith =>
      __$$ExerciseModelImplCopyWithImpl<_$ExerciseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExerciseModelImplToJson(this);
  }
}

abstract class _ExerciseModel extends ExerciseModel {
  const factory _ExerciseModel({
    @HiveField(0) @JsonKey(name: "_id") String? id,
    @HiveField(1) String? name,
    @HiveField(2) String? description,
    @HiveField(3) String? video,
    @HiveField(4) List<int> sets,
    @HiveField(5) int? restInSeconds,
    @HiveField(6) String? createdAt,
    @HiveField(7) String? updatedAt,
    @HiveField(8) String? image,
    @HiveField(9) List<String> instructions,
  }) = _$ExerciseModelImpl;
  const _ExerciseModel._() : super._();

  factory _ExerciseModel.fromJson(Map<String, dynamic> json) =
      _$ExerciseModelImpl.fromJson;

  @override
  @HiveField(0)
  @JsonKey(name: "_id")
  String? get id;
  @override
  @HiveField(1)
  String? get name;
  @override
  @HiveField(2)
  String? get description;
  @override
  @HiveField(3)
  String? get video;
  @override
  @HiveField(4)
  List<int> get sets;
  @override
  @HiveField(5)
  int? get restInSeconds;
  @override
  @HiveField(6)
  String? get createdAt;
  @override
  @HiveField(7)
  String? get updatedAt;
  @override
  @HiveField(8)
  String? get image;
  @override
  @HiveField(9)
  List<String> get instructions;

  /// Create a copy of ExerciseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExerciseModelImplCopyWith<_$ExerciseModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
