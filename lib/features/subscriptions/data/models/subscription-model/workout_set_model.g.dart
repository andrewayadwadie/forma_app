// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_set_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkoutSetModelImpl _$$WorkoutSetModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkoutSetModelImpl(
      setNumber: (json['setNumber'] as num).toInt(),
      weight: (json['weight'] as num).toInt(),
      reps: (json['reps'] as num).toInt(),
      id: json['_id'] as String,
    );

Map<String, dynamic> _$$WorkoutSetModelImplToJson(
        _$WorkoutSetModelImpl instance) =>
    <String, dynamic>{
      'setNumber': instance.setNumber,
      'weight': instance.weight,
      'reps': instance.reps,
      '_id': instance.id,
    };
