import 'package:bloc/bloc.dart';
import '../../../../../core/enums/request_state.dart';
import '../../../data/models/program-model/program_model.dart';
import '../../../data/models/question-model/question_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain/usecase/get_questions_usecase.dart';
import '../../../domain/usecase/get_recommended_program_usecase.dart';

part 'quiz_bloc.freezed.dart';
part 'quiz_event.dart';
part 'quiz_state.dart';

@injectable
class QuizBloc extends Bloc<QuizEvent, QuizState> {
  final GetQuestionsUseCase getQuestions;
  final GetRecommendedProgramUsecase getRecommendedProgram;
  QuizBloc({required this.getQuestions, required this.getRecommendedProgram})
      : super(QuizState()) {
    on<_Started>((event, emit) async {
      emit(state.copyWith(requestState: RequestState.loading));
      final response = await getQuestions(const GetQuestionsParams());
      response.fold((l) {
        emit(state.copyWith(
            requestState: RequestState.error, errorMsg: l.message));
      }, (r) {
        emit(state.copyWith(requestState: RequestState.loaded, questions: r));
      });
      on<_NextQuestion>((event, emit) {
        emit(state.copyWith(currentIndex: state.currentIndex + 1));
      });
      on<_AnswerQuestion>((event, emit) {
        Map<int, int> newAnswers = Map.from(state.selectedAnswersIds);

        if (newAnswers.keys.contains(event.questionId)) {
          newAnswers[event.questionId] = event.answerId;
        } else {
          newAnswers.putIfAbsent(event.questionId, () => event.answerId);
        }

        emit(state.copyWith(selectedAnswersIds: newAnswers));
      });
      on<_Submit>((event, emit) async {
        emit(state.copyWith(requestState: RequestState.loading));
        final response =
            await getRecommendedProgram(const GetRecommendedProgramParams());
        response.fold((l) {
          emit(state.copyWith(
              requestState: RequestState.error, errorMsg: l.message));
        }, (r) {
          emit(state.copyWith(
              requestState: RequestState.loaded, recommendedProgram: r));
        });
      });
    });
  }
}
