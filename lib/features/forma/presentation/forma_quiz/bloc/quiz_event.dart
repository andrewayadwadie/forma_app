part of 'quiz_bloc.dart';

@freezed
class QuizEvent with _$QuizEvent {
  const factory QuizEvent.started() = _Started;
  const factory QuizEvent.nextQuestion() = _NextQuestion;
  const factory QuizEvent.answerQuestion(
      {required int answerId, required int questionId}) = _AnswerQuestion;
  const factory QuizEvent.submit() = _Submit;
}
