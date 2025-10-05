// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supscrition_set.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionSetImpl _$$SubscriptionSetImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionSetImpl(
      id: json['_id'] as String,
      setNumber: (json['setNumber'] as num?)?.toInt() ?? 0,
      weight: (json['weight'] as num?)?.toInt() ?? 0,
      reps: (json['reps'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$SubscriptionSetImplToJson(
        _$SubscriptionSetImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'setNumber': instance.setNumber,
      'weight': instance.weight,
      'reps': instance.reps,
    };
