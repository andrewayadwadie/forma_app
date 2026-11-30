// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SubscriptionModel _$SubscriptionModelFromJson(Map<String, dynamic> json) {
  return _SubscriptionModel.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionModel {
  @JsonKey(name: "_id")
  String get id => throw _privateConstructorUsedError;
  String? get date => throw _privateConstructorUsedError;
  int get progress => throw _privateConstructorUsedError;
  bool get isFreeTrial => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  String? get type => throw _privateConstructorUsedError;
  ProgramModel? get package => throw _privateConstructorUsedError;
  List<SubscriptionWorkoutCompleted>? get workoutsCompleted =>
      throw _privateConstructorUsedError;

  /// Serializes this SubscriptionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionModelCopyWith<SubscriptionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionModelCopyWith<$Res> {
  factory $SubscriptionModelCopyWith(
    SubscriptionModel value,
    $Res Function(SubscriptionModel) then,
  ) = _$SubscriptionModelCopyWithImpl<$Res, SubscriptionModel>;
  @useResult
  $Res call({
    @JsonKey(name: "_id") String id,
    String? date,
    int progress,
    bool isFreeTrial,
    bool isActive,
    String? type,
    ProgramModel? package,
    List<SubscriptionWorkoutCompleted>? workoutsCompleted,
  });

  $ProgramModelCopyWith<$Res>? get package;
}

/// @nodoc
class _$SubscriptionModelCopyWithImpl<$Res, $Val extends SubscriptionModel>
    implements $SubscriptionModelCopyWith<$Res> {
  _$SubscriptionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = freezed,
    Object? progress = null,
    Object? isFreeTrial = null,
    Object? isActive = null,
    Object? type = freezed,
    Object? package = freezed,
    Object? workoutsCompleted = freezed,
  }) {
    return _then(
      _value.copyWith(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String?,
        progress: null == progress
            ? _value.progress
            : progress // ignore: cast_nullable_to_non_nullable
                  as int,
        isFreeTrial: null == isFreeTrial
            ? _value.isFreeTrial
            : isFreeTrial // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        type: freezed == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String?,
        package: freezed == package
            ? _value.package
            : package // ignore: cast_nullable_to_non_nullable
                  as ProgramModel?,
        workoutsCompleted: freezed == workoutsCompleted
            ? _value.workoutsCompleted
            : workoutsCompleted // ignore: cast_nullable_to_non_nullable
                  as List<SubscriptionWorkoutCompleted>?,
      ) as $Val,
    );
  }

  /// Create a copy of SubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProgramModelCopyWith<$Res>? get package {
    if (_value.package == null) {
      return null;
    }

    return $ProgramModelCopyWith<$Res>(_value.package!, (value) {
      return _then(_value.copyWith(package: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SubscriptionModelImplCopyWith<$Res>
    implements $SubscriptionModelCopyWith<$Res> {
  factory _$$SubscriptionModelImplCopyWith(
    _$SubscriptionModelImpl value,
    $Res Function(_$SubscriptionModelImpl) then,
  ) = __$$SubscriptionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: "_id") String id,
    String? date,
    int progress,
    bool isFreeTrial,
    bool isActive,
    String? type,
    ProgramModel? package,
    List<SubscriptionWorkoutCompleted>? workoutsCompleted,
  });

  @override
  $ProgramModelCopyWith<$Res>? get package;
}

/// @nodoc
class __$$SubscriptionModelImplCopyWithImpl<$Res>
    extends _$SubscriptionModelCopyWithImpl<$Res, _$SubscriptionModelImpl>
    implements _$$SubscriptionModelImplCopyWith<$Res> {
  __$$SubscriptionModelImplCopyWithImpl(
    _$SubscriptionModelImpl _value,
    $Res Function(_$SubscriptionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = freezed,
    Object? progress = null,
    Object? isFreeTrial = null,
    Object? isActive = null,
    Object? type = freezed,
    Object? package = freezed,
    Object? workoutsCompleted = freezed,
  }) {
    return _then(
      _$SubscriptionModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String?,
        progress: null == progress
            ? _value.progress
            : progress // ignore: cast_nullable_to_non_nullable
                  as int,
        isFreeTrial: null == isFreeTrial
            ? _value.isFreeTrial
            : isFreeTrial // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        type: freezed == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String?,
        package: freezed == package
            ? _value.package
            : package // ignore: cast_nullable_to_non_nullable
                  as ProgramModel?,
        workoutsCompleted: freezed == workoutsCompleted
            ? _value._workoutsCompleted
            : workoutsCompleted // ignore: cast_nullable_to_non_nullable
                  as List<SubscriptionWorkoutCompleted>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionModelImpl extends _SubscriptionModel {
  const _$SubscriptionModelImpl({
    @JsonKey(name: "_id") required this.id,
    this.date,
    this.progress = 0,
    this.isFreeTrial = false,
    this.isActive = false,
    this.type,
    this.package,
    List<SubscriptionWorkoutCompleted>? workoutsCompleted,
  }) : _workoutsCompleted = workoutsCompleted,
       super._();

  factory _$SubscriptionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionModelImplFromJson(json);

  @override
  @JsonKey(name: "_id")
  final String id;
  @override
  final String? date;
  @override
  @JsonKey()
  final int progress;
  @override
  @JsonKey()
  final bool isFreeTrial;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final String? type;
  @override
  final ProgramModel? package;
  final List<SubscriptionWorkoutCompleted>? _workoutsCompleted;
  @override
  List<SubscriptionWorkoutCompleted>? get workoutsCompleted {
    final value = _workoutsCompleted;
    if (value == null) return null;
    if (_workoutsCompleted is EqualUnmodifiableListView)
      return _workoutsCompleted;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'SubscriptionModel(id: $id, date: $date, progress: $progress, isFreeTrial: $isFreeTrial, isActive: $isActive, type: $type, package: $package, workoutsCompleted: $workoutsCompleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.progress, progress) ||
                other.progress == progress) &&
            (identical(other.isFreeTrial, isFreeTrial) ||
                other.isFreeTrial == isFreeTrial) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.package, package) || other.package == package) &&
            const DeepCollectionEquality().equals(
              other._workoutsCompleted,
              _workoutsCompleted,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    date,
    progress,
    isFreeTrial,
    isActive,
    type,
    package,
    const DeepCollectionEquality().hash(_workoutsCompleted),
  );

  /// Create a copy of SubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionModelImplCopyWith<_$SubscriptionModelImpl> get copyWith =>
      __$$SubscriptionModelImplCopyWithImpl<_$SubscriptionModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionModelImplToJson(this);
  }
}

abstract class _SubscriptionModel extends SubscriptionModel {
  const factory _SubscriptionModel({
    @JsonKey(name: "_id") required String id,
    String? date,
    int progress,
    bool isFreeTrial,
    bool isActive,
    String? type,
    ProgramModel? package,
    List<SubscriptionWorkoutCompleted>? workoutsCompleted,
  }) = _$SubscriptionModelImpl;
  const _SubscriptionModel._() : super._();

  factory _SubscriptionModel.fromJson(Map<String, dynamic> json) =
      _$SubscriptionModelImpl.fromJson;

  @override
  @JsonKey(name: "_id")
  String get id;
  @override
  String? get date;
  @override
  int get progress;
  @override
  bool get isFreeTrial;
  @override
  bool get isActive;
  @override
  String? get type;
  @override
  ProgramModel? get package;
  @override
  List<SubscriptionWorkoutCompleted>? get workoutsCompleted;

  /// Create a copy of SubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionModelImplCopyWith<_$SubscriptionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
