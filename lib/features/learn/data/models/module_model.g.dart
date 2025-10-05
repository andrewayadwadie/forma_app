// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'module_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ModuleModelImpl _$$ModuleModelImplFromJson(Map<String, dynamic> json) =>
    _$ModuleModelImpl(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      videosList: (json['videosList'] as List<dynamic>?)
              ?.map((e) => ModuleVideoModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      storiesList: (json['storiesList'] as List<dynamic>?)
              ?.map((e) => ModuleStoryModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$ModuleModelImplToJson(_$ModuleModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'videosList': instance.videosList,
      'storiesList': instance.storiesList,
    };

_$ModuleVideoModelImpl _$$ModuleVideoModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ModuleVideoModelImpl(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      videoDuration: json['videoDuration'] as String?,
      image: json['image'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
    );

Map<String, dynamic> _$$ModuleVideoModelImplToJson(
        _$ModuleVideoModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'videoDuration': instance.videoDuration,
      'image': instance.image,
      'avatarUrl': instance.avatarUrl,
    };

_$ModuleStoryModelImpl _$$ModuleStoryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ModuleStoryModelImpl(
      id: (json['id'] as num?)?.toInt(),
      text: json['text'] as String?,
      thumbal: json['thumbal'] as String?,
      imagesUrl: (json['imagesUrl'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$ModuleStoryModelImplToJson(
        _$ModuleStoryModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'thumbal': instance.thumbal,
      'imagesUrl': instance.imagesUrl,
    };
