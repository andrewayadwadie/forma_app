import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import 'widgets/forma_quiz_app_bar.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/router/router.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';

@RoutePage()
class FormaQuizScreen extends StatelessWidget {
  const FormaQuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FormaQuizAppBar(),
      body: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            Gap(150.h),
            IconWidget(
              iconConfig: IconConfig(
                name: AppIcons.quizIcon,
              ),
            ),
            Gap(10.h),
            AppText(
              title: LocaleKeys.quiz_to_help_you_decide,
              style: AppTextStyle.poppinsBlackW600F20,
            )..modifyStyle(
                  modifiedStyle: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 24.sp,
              )),
            Gap(5.h),
            AppText.full(
              title:
                  "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum.",
              style: AppTextStyle.poppinsBlackW400F14,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: AppButton.basic(
          title: LocaleKeys.start,
          appButtonConfig: AppButtonConfig(
            margin: EdgeInsets.symmetric(vertical: 15.h),
            padding: EdgeInsets.zero,
            width: double.infinity,
          ),
          onTap: () {
            context.router.push(QuizSelectionRoute());
          },
        ),
      ),
    );
  }
}
