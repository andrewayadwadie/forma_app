import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

class NoSubscriptionBuilder extends StatelessWidget {
  const NoSubscriptionBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppText.full(
          title: LocaleKeys.you_dont_have_any_program_to_subscribe_yet,
          style: AppTextStyle.poppinsBlackW900F28,
          textAlign: TextAlign.center,
        )..modifyStyle(
              modifiedStyle: TextStyle(
            fontSize: 24.sp,
          )),
        Gap(20.h),
        Center(
          child: AppButton.basic(
            onTap: () {},
            title: LocaleKeys.take_our_quiz,
            appButtonConfig: AppButtonConfig(
              borderRadius: 70.r,
            ),
          ),
        ),
      ],
    );
  }
}
