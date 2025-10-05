// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkoutModelImpl _$$WorkoutModelImplFromJson(Map<String, dynamic> json) =>
    _$WorkoutModelImpl(
      weeks: (json['weeks'] as List<dynamic>?)
              ?.map((e) => WeekModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$WorkoutModelImplToJson(_$WorkoutModelImpl instance) =>
    <String, dynamic>{
      'weeks': instance.weeks,
    };

_$WeekModelImpl _$$WeekModelImplFromJson(Map<String, dynamic> json) =>
    _$WeekModelImpl(
      id: json['_id'] as String?,
      number: (json['number'] as num?)?.toInt(),
      days: (json['days'] as List<dynamic>?)
              ?.map((e) => DayModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$WeekModelImplToJson(_$WeekModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'number': instance.number,
      'days': instance.days,
    };
