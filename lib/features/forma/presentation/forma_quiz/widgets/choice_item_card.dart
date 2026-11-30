import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../data/models/question-model/question_model.dart';
import '../bloc/quiz_bloc.dart';

class ChoiceItemCard extends StatelessWidget {
  const ChoiceItemCard({
    super.key,
    required this.questionId,
    required this.choice,
  });
  final int questionId;
  final ChoiceModel choice;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<QuizBloc, QuizState, Map<int, int>>(
      selector: (state) {
        return state.selectedAnswersIds;
      },
      builder: (context, state) {
        return GestureDetector(
          onTap: () {
            context.read<QuizBloc>().add(
                  QuizEvent.answerQuestion(
                    answerId: choice.id!,
                    questionId: questionId,
                  ),
                );
          },
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 5.h),
            padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 10.w),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: state[questionId] == choice.id!
                    ? AppColors.primaryColor
                    : Colors.white,
                border: Border.all(
                  color: AppColors.black.withValues(alpha: 0.1),
                )),
            child: Row(
              children: [
                Expanded(
                  child: AppText(
                    title: (choice.answerText ?? ""),
                    style: state[questionId] == choice.id!
                        ? AppTextStyle.poppinsWhiteW500F14
                        : AppTextStyle.poppinsBlackW500F14,
                  ),
                ),
                Spacer(),
                Container(
                  decoration: state[questionId] != choice.id!
                      ? null
                      : BoxDecoration(
                          color: state[questionId] == choice.id!
                              ? AppColors.white
                              : Colors.transparent,
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: 1,
                            color: AppColors.white,
                          ),
                        ),
                  child: Container(
                    width: 15.w,
                    height: 15.w,
                    decoration: BoxDecoration(
                      color: state[questionId] == choice.id!
                          ? AppColors.white
                          : Colors.transparent,
                      shape: BoxShape.circle,
                      border: Border.all(
                        width: state[questionId] != choice.id! ? 1 : 3,
                        color: state[questionId] != choice.id!
                            ? AppColors.black.withValues(alpha: 0.3)
                            : AppColors.primaryColor,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
