// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionModelImpl _$$SubscriptionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionModelImpl(
      id: json['_id'] as String,
      date: json['date'] as String?,
      progress: (json['progress'] as num?)?.toInt() ?? 0,
      isFreeTrial: json['isFreeTrial'] as bool? ?? false,
      isActive: json['isActive'] as bool? ?? false,
      type: json['type'] as String?,
      package: json['package'] == null
          ? null
          : ProgramModel.fromJson(json['package'] as Map<String, dynamic>),
      workoutsCompleted: (json['workoutsCompleted'] as List<dynamic>?)
          ?.map((e) =>
              SubscriptionWorkoutCompleted.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$SubscriptionModelImplToJson(
        _$SubscriptionModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'date': instance.date,
      'progress': instance.progress,
      'isFreeTrial': instance.isFreeTrial,
      'isActive': instance.isActive,
      'type': instance.type,
      'package': instance.package,
      'workoutsCompleted': instance.workoutsCompleted,
    };
