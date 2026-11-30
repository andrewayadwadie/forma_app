import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/di/injection.dart';
import '../../../../../core/router/router.dart';
import '../../../../../core/shared_widgets/app_toast.dart';
import '../../../../../core/shared_widgets/loading_widget.dart';
import '../widgets/question_selection_builder.dart';

import '../../../../../core/enums/request_state.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../generated/translations.g.dart';
import '../bloc/quiz_bloc.dart';
import '../widgets/forma_quiz_app_bar.dart';

@RoutePage()
class QuizSelectionScreen extends StatelessWidget {
  const QuizSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      lazy: false,
      create: (context) => getIt.get<QuizBloc>()..add(QuizEvent.started()),
      child: BlocListener<QuizBloc, QuizState>(
        listener: (context, state) {
          if (state.requestState == RequestState.loaded &&
              state.recommendedProgram != null) {
            context.router.replace(RecommendedProgramRoute(
                recommanedProgram: state.recommendedProgram!));
          }
        },
        child: BlocBuilder<QuizBloc, QuizState>(
          builder: (context, state) {
            return Scaffold(
              appBar: FormaQuizAppBar(
                step: state.currentIndex + 1,
                stepsCounts: state.questions.length,
              ),
              body: state.requestState == RequestState.loading
                  ? Center(child: LoadingWidget())
                  : state.questions.isEmpty
                      ? const Center(
                          child: Text('No Questions'),
                        )
                      : QuestionSelectionBuilder(
                          question: state.questions[state.currentIndex]),
              bottomNavigationBar: Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: AppButton.basic(
                  loading: state.requestState == RequestState.loading,
                  title: LocaleKeys.next_question,
                  appButtonConfig: AppButtonConfig(
                    margin: EdgeInsets.symmetric(vertical: 15.h),
                    padding: EdgeInsets.zero,
                    width: double.infinity,
                  ),
                  onTap: () {
                    if (!state.selectedAnswersIds.keys
                        .contains(state.questions[state.currentIndex].id)) {
                      AppToast.showErrorToast(
                          context, LocaleKeys.must_select_answer);
                    } else {
                      if (state.currentIndex == state.questions.length - 1) {
                        context.read<QuizBloc>().add(QuizEvent.submit());
                      } else {
                        context.read<QuizBloc>().add(QuizEvent.nextQuestion());
                      }
                    }
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
