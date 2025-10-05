// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_model.freezed.dart';
part 'question_model.g.dart';

@freezed
class QuestionModel with _$QuestionModel {
  const QuestionModel._();

  const factory QuestionModel({
    int? id,
    String? questionText,
    String? questiondesc,
    @Default([]) List<ChoiceModel> choices,
  }) = _QuestionModel;
  factory QuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionModelFromJson(json);
}

@freezed
class ChoiceModel with _$ChoiceModel {
  const ChoiceModel._();

  const factory ChoiceModel({
    int? id,
    String? answerText,
  }) = _ChoiceModel;
  factory ChoiceModel.fromJson(Map<String, dynamic> json) =>
      _$ChoiceModelFromJson(json);
}
