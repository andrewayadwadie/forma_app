import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../data/models/question-model/question_model.dart';
import 'choice_item_card.dart';
import 'package:gap/gap.dart';

class QuestionSelectionBuilder extends StatelessWidget {
  const QuestionSelectionBuilder({super.key, required this.question});
  final QuestionModel question;
  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            Gap(10.h),
            AppText(
              title: question.questionText ?? "",
              style: AppTextStyle.poppinsBlackW800F24,
            ),
            Gap(20.h),
            AppText(
              title: question.questiondesc ?? "",
              style: AppTextStyle.poppinsBlackW400F14,
            ),
            Gap(20.h),
            Expanded(
              child: ListView(
                children: List.generate(question.choices.length, (index) {
                  return ChoiceItemCard(
                      questionId: question.id!,
                      choice: question.choices[index]);
                }),
              ),
            ),
          ],
        ));
  }
}
