part of 'quiz_bloc.dart';

@freezed
class QuizState with _$QuizState {
  const factory QuizState({
    @Default(RequestState.init) RequestState requestState,
    @Default([]) List<QuestionModel> questions,
    @Default(0) int currentIndex,
    @Default({}) Map<int, int> selectedAnswersIds,
    String? errorMsg,
    ProgramModel? recommendedProgram,
  }) = _QuizState;
}
