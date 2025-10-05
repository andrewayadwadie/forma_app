// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_set_rest_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SetRestModelImpl _$$SetRestModelImplFromJson(Map<String, dynamic> json) =>
    _$SetRestModelImpl(
      id: json['_id'] as String?,
      isNormalSet: json['isNormalSet'] as bool? ?? true,
      isRest: json['isRest'] as bool? ?? true,
      isFinished: json['isFinished'] as bool? ?? false,
      circuitName: json['circuitName'] as String?,
      circuitLabel: json['circuitLabel'] as String?,
      circuitModel: json['circuitModel'] == null
          ? null
          : CircuitModel.fromJson(json['circuitModel'] as Map<String, dynamic>),
      restInSeconds: (json['restInSeconds'] as num?)?.toInt(),
      currentSetNumber: (json['currentSetNumber'] as num?)?.toInt(),
      circuitLength: (json['circuitLength'] as num?)?.toInt(),
      circuitIndex: (json['circuitIndex'] as num?)?.toInt(),
      exerciseIndex: (json['exerciseIndex'] as num?)?.toInt(),
      setIndex: (json['setIndex'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$SetRestModelImplToJson(_$SetRestModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'isNormalSet': instance.isNormalSet,
      'isRest': instance.isRest,
      'isFinished': instance.isFinished,
      'circuitName': instance.circuitName,
      'circuitLabel': instance.circuitLabel,
      'circuitModel': instance.circuitModel,
      'restInSeconds': instance.restInSeconds,
      'currentSetNumber': instance.currentSetNumber,
      'circuitLength': instance.circuitLength,
      'circuitIndex': instance.circuitIndex,
      'exerciseIndex': instance.exerciseIndex,
      'setIndex': instance.setIndex,
    };
