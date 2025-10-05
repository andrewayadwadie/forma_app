// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_workout_completed.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionWorkoutCompletedImpl _$$SubscriptionWorkoutCompletedImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionWorkoutCompletedImpl(
      id: json['_id'] as String,
      weekNumber: (json['weekNumber'] as num?)?.toInt() ?? 0,
      dayNumber: (json['dayNumber'] as num?)?.toInt() ?? 0,
      circuitIndex: (json['circuitIndex'] as num?)?.toInt() ?? 0,
      workoutIndex: (json['workoutIndex'] as num?)?.toInt() ?? 0,
      isCompleted: json['isCompleted'] as bool? ?? true,
      sets: (json['sets'] as List<dynamic>?)
          ?.map((e) => SubscriptionSet.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$SubscriptionWorkoutCompletedImplToJson(
        _$SubscriptionWorkoutCompletedImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'weekNumber': instance.weekNumber,
      'dayNumber': instance.dayNumber,
      'circuitIndex': instance.circuitIndex,
      'workoutIndex': instance.workoutIndex,
      'isCompleted': instance.isCompleted,
      'sets': instance.sets,
    };
