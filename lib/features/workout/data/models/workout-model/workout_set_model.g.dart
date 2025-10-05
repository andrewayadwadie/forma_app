// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_set_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SetModelImpl _$$SetModelImplFromJson(Map<String, dynamic> json) =>
    _$SetModelImpl(
      id: json['_id'] as String?,
      stroyType: $enumDecodeNullable(_$StroyTypeEnumMap, json['stroyType']) ??
          StroyType.setType,
      currentSetIndex: (json['currentSetIndex'] as num?)?.toInt(),
      setNumber: (json['setNumber'] as num?)?.toInt(),
      setRepCount: (json['setRepCount'] as num?)?.toInt(),
      weekNumber: (json['weekNumber'] as num?)?.toInt(),
      dayNumber: (json['dayNumber'] as num?)?.toInt(),
      dayImg: json['dayImg'] as String?,
      cuircuitName: json['cuircuitName'] as String?,
      cuircuitLabel: json['cuircuitLabel'] as String?,
      cuircuitIndex: (json['cuircuitIndex'] as num?)?.toInt(),
      isNormalSet: json['isNormalSet'] as bool? ?? true,
      exerciseIndex: (json['exerciseIndex'] as num?)?.toInt(),
      exerciseName: json['exerciseName'] as String?,
      exerciseDescription: json['exerciseDescription'] as String?,
      exerciseVideoUrl: json['exerciseVideoUrl'] as String?,
      instructions: (json['instructions'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      restInSeconds: (json['restInSeconds'] as num?)?.toInt(),
      isCompleted: json['isCompleted'] as bool? ?? false,
      weight: (json['weight'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$SetModelImplToJson(_$SetModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'stroyType': _$StroyTypeEnumMap[instance.stroyType]!,
      'currentSetIndex': instance.currentSetIndex,
      'setNumber': instance.setNumber,
      'setRepCount': instance.setRepCount,
      'weekNumber': instance.weekNumber,
      'dayNumber': instance.dayNumber,
      'dayImg': instance.dayImg,
      'cuircuitName': instance.cuircuitName,
      'cuircuitLabel': instance.cuircuitLabel,
      'cuircuitIndex': instance.cuircuitIndex,
      'isNormalSet': instance.isNormalSet,
      'exerciseIndex': instance.exerciseIndex,
      'exerciseName': instance.exerciseName,
      'exerciseDescription': instance.exerciseDescription,
      'exerciseVideoUrl': instance.exerciseVideoUrl,
      'instructions': instance.instructions,
      'restInSeconds': instance.restInSeconds,
      'isCompleted': instance.isCompleted,
      'weight': instance.weight,
    };

const _$StroyTypeEnumMap = {
  StroyType.setType: 'setType',
  StroyType.restType: 'restType',
};
