// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'program_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProgramModelImpl _$$ProgramModelImplFromJson(Map<String, dynamic> json) =>
    _$ProgramModelImpl(
      id: json['_id'] as String?,
      image: json['image'] as String?,
      gymVideo: json['gymVideo'] as String?,
      homeVideo: json['homeVideo'] as String?,
      description: json['description'] as String?,
      activeParts: json['activeParts'] as String?,
      faqs: json['faqs'] as String?,
      duration: json['duration'] as String?,
      daysPerWeek: (json['daysPerWeek'] as num?)?.toInt(),
      price: (json['price'] as num?)?.toDouble(),
      name: json['name'] as String?,
      numberOfWeeks: (json['numberOfWeeks'] as num?)?.toInt(),
      targetedMuscles: (json['targetedMuscles'] as List<dynamic>?)
              ?.map((e) =>
                  TargetedMuscleModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      workout: json['workout'] == null
          ? null
          : WorkoutModel.fromJson(json['workout'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ProgramModelImplToJson(_$ProgramModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'image': instance.image,
      'gymVideo': instance.gymVideo,
      'homeVideo': instance.homeVideo,
      'description': instance.description,
      'activeParts': instance.activeParts,
      'faqs': instance.faqs,
      'duration': instance.duration,
      'daysPerWeek': instance.daysPerWeek,
      'price': instance.price,
      'name': instance.name,
      'numberOfWeeks': instance.numberOfWeeks,
      'targetedMuscles': instance.targetedMuscles,
      'workout': instance.workout,
    };
