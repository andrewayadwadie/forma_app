// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_completed_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkoutsCompletedModelImpl _$$WorkoutsCompletedModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkoutsCompletedModelImpl(
      weekNumber: (json['weekNumber'] as num).toInt(),
      dayNumber: (json['dayNumber'] as num).toInt(),
      circuitIndex: (json['circuitIndex'] as num).toInt(),
      workoutIndex: (json['workoutIndex'] as num).toInt(),
      isCompleted: json['isCompleted'] as bool,
      sets: (json['sets'] as List<dynamic>)
          .map((e) => WorkoutSetModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['_id'] as String,
    );

Map<String, dynamic> _$$WorkoutsCompletedModelImplToJson(
        _$WorkoutsCompletedModelImpl instance) =>
    <String, dynamic>{
      'weekNumber': instance.weekNumber,
      'dayNumber': instance.dayNumber,
      'circuitIndex': instance.circuitIndex,
      'workoutIndex': instance.workoutIndex,
      'isCompleted': instance.isCompleted,
      'sets': instance.sets,
      '_id': instance.id,
    };
