// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'targeted_muscles_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TargetedMuscleModelImpl _$$TargetedMuscleModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TargetedMuscleModelImpl(
      muscle: json['muscle'] as String?,
      percentage: (json['percentage'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$TargetedMuscleModelImplToJson(
        _$TargetedMuscleModelImpl instance) =>
    <String, dynamic>{
      'muscle': instance.muscle,
      'percentage': instance.percentage,
    };
