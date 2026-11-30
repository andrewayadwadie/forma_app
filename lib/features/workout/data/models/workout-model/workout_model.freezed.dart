// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WorkoutModel _$WorkoutModelFromJson(Map<String, dynamic> json) {
  return _WorkoutModel.fromJson(json);
}

/// @nodoc
mixin _$WorkoutModel {
  List<WeekModel> get weeks => throw _privateConstructorUsedError;

  /// Serializes this WorkoutModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkoutModelCopyWith<WorkoutModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutModelCopyWith<$Res> {
  factory $WorkoutModelCopyWith(
    WorkoutModel value,
    $Res Function(WorkoutModel) then,
  ) = _$WorkoutModelCopyWithImpl<$Res, WorkoutModel>;
  @useResult
  $Res call({List<WeekModel> weeks});
}

/// @nodoc
class _$WorkoutModelCopyWithImpl<$Res, $Val extends WorkoutModel>
    implements $WorkoutModelCopyWith<$Res> {
  _$WorkoutModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? weeks = null}) {
    return _then(
      _value.copyWith(
        weeks: null == weeks
            ? _value.weeks
            : weeks // ignore: cast_nullable_to_non_nullable
                  as List<WeekModel>,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WorkoutModelImplCopyWith<$Res>
    implements $WorkoutModelCopyWith<$Res> {
  factory _$$WorkoutModelImplCopyWith(
    _$WorkoutModelImpl value,
    $Res Function(_$WorkoutModelImpl) then,
  ) = __$$WorkoutModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WeekModel> weeks});
}

/// @nodoc
class __$$WorkoutModelImplCopyWithImpl<$Res>
    extends _$WorkoutModelCopyWithImpl<$Res, _$WorkoutModelImpl>
    implements _$$WorkoutModelImplCopyWith<$Res> {
  __$$WorkoutModelImplCopyWithImpl(
    _$WorkoutModelImpl _value,
    $Res Function(_$WorkoutModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? weeks = null}) {
    return _then(
      _$WorkoutModelImpl(
        weeks: null == weeks
            ? _value._weeks
            : weeks // ignore: cast_nullable_to_non_nullable
                  as List<WeekModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkoutModelImpl extends _WorkoutModel {
  const _$WorkoutModelImpl({List<WeekModel> weeks = const []})
    : _weeks = weeks,
      super._();

  factory _$WorkoutModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkoutModelImplFromJson(json);

  final List<WeekModel> _weeks;
  @override
  @JsonKey()
  List<WeekModel> get weeks {
    if (_weeks is EqualUnmodifiableListView) return _weeks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_weeks);
  }

  @override
  String toString() {
    return 'WorkoutModel(weeks: $weeks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutModelImpl &&
            const DeepCollectionEquality().equals(other._weeks, _weeks));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_weeks));

  /// Create a copy of WorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutModelImplCopyWith<_$WorkoutModelImpl> get copyWith =>
      __$$WorkoutModelImplCopyWithImpl<_$WorkoutModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkoutModelImplToJson(this);
  }
}

abstract class _WorkoutModel extends WorkoutModel {
  const factory _WorkoutModel({List<WeekModel> weeks}) = _$WorkoutModelImpl;
  const _WorkoutModel._() : super._();

  factory _WorkoutModel.fromJson(Map<String, dynamic> json) =
      _$WorkoutModelImpl.fromJson;

  @override
  List<WeekModel> get weeks;

  /// Create a copy of WorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkoutModelImplCopyWith<_$WorkoutModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WeekModel _$WeekModelFromJson(Map<String, dynamic> json) {
  return _WeekModel.fromJson(json);
}

/// @nodoc
mixin _$WeekModel {
  @JsonKey(name: "_id")
  String? get id => throw _privateConstructorUsedError;
  int? get number => throw _privateConstructorUsedError;
  List<DayModel> get days => throw _privateConstructorUsedError;

  /// Serializes this WeekModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WeekModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WeekModelCopyWith<WeekModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WeekModelCopyWith<$Res> {
  factory $WeekModelCopyWith(WeekModel value, $Res Function(WeekModel) then) =
      _$WeekModelCopyWithImpl<$Res, WeekModel>;
  @useResult
  $Res call({
    @JsonKey(name: "_id") String? id,
    int? number,
    List<DayModel> days,
  });
}

/// @nodoc
class _$WeekModelCopyWithImpl<$Res, $Val extends WeekModel>
    implements $WeekModelCopyWith<$Res> {
  _$WeekModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WeekModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? number = freezed,
    Object? days = null,
  }) {
    return _then(
      _value.copyWith(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        number: freezed == number
            ? _value.number
            : number // ignore: cast_nullable_to_non_nullable
                  as int?,
        days: null == days
            ? _value.days
            : days // ignore: cast_nullable_to_non_nullable
                  as List<DayModel>,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WeekModelImplCopyWith<$Res>
    implements $WeekModelCopyWith<$Res> {
  factory _$$WeekModelImplCopyWith(
    _$WeekModelImpl value,
    $Res Function(_$WeekModelImpl) then,
  ) = __$$WeekModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: "_id") String? id,
    int? number,
    List<DayModel> days,
  });
}

/// @nodoc
class __$$WeekModelImplCopyWithImpl<$Res>
    extends _$WeekModelCopyWithImpl<$Res, _$WeekModelImpl>
    implements _$$WeekModelImplCopyWith<$Res> {
  __$$WeekModelImplCopyWithImpl(
    _$WeekModelImpl _value,
    $Res Function(_$WeekModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WeekModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? number = freezed,
    Object? days = null,
  }) {
    return _then(
      _$WeekModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        number: freezed == number
            ? _value.number
            : number // ignore: cast_nullable_to_non_nullable
                  as int?,
        days: null == days
            ? _value._days
            : days // ignore: cast_nullable_to_non_nullable
                  as List<DayModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WeekModelImpl extends _WeekModel {
  const _$WeekModelImpl({
    @JsonKey(name: "_id") this.id,
    this.number,
    List<DayModel> days = const [],
  }) : _days = days,
       super._();

  factory _$WeekModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WeekModelImplFromJson(json);

  @override
  @JsonKey(name: "_id")
  final String? id;
  @override
  final int? number;
  final List<DayModel> _days;
  @override
  @JsonKey()
  List<DayModel> get days {
    if (_days is EqualUnmodifiableListView) return _days;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_days);
  }

  @override
  String toString() {
    return 'WeekModel(id: $id, number: $number, days: $days)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WeekModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.number, number) || other.number == number) &&
            const DeepCollectionEquality().equals(other._days, _days));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    number,
    const DeepCollectionEquality().hash(_days),
  );

  /// Create a copy of WeekModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WeekModelImplCopyWith<_$WeekModelImpl> get copyWith =>
      __$$WeekModelImplCopyWithImpl<_$WeekModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WeekModelImplToJson(this);
  }
}

abstract class _WeekModel extends WeekModel {
  const factory _WeekModel({
    @JsonKey(name: "_id") String? id,
    int? number,
    List<DayModel> days,
  }) = _$WeekModelImpl;
  const _WeekModel._() : super._();

  factory _WeekModel.fromJson(Map<String, dynamic> json) =
      _$WeekModelImpl.fromJson;

  @override
  @JsonKey(name: "_id")
  String? get id;
  @override
  int? get number;
  @override
  List<DayModel> get days;

  /// Create a copy of WeekModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WeekModelImplCopyWith<_$WeekModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
