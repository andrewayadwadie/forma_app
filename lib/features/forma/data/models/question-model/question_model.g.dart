// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuestionModelImpl _$$QuestionModelImplFromJson(Map<String, dynamic> json) =>
    _$QuestionModelImpl(
      id: (json['id'] as num?)?.toInt(),
      questionText: json['questionText'] as String?,
      questiondesc: json['questiondesc'] as String?,
      choices: (json['choices'] as List<dynamic>?)
              ?.map((e) => ChoiceModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$QuestionModelImplToJson(_$QuestionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'questionText': instance.questionText,
      'questiondesc': instance.questiondesc,
      'choices': instance.choices,
    };

_$ChoiceModelImpl _$$ChoiceModelImplFromJson(Map<String, dynamic> json) =>
    _$ChoiceModelImpl(
      id: (json['id'] as num?)?.toInt(),
      answerText: json['answerText'] as String?,
    );

Map<String, dynamic> _$$ChoiceModelImplToJson(_$ChoiceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'answerText': instance.answerText,
    };
