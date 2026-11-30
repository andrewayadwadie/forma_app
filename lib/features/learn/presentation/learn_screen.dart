import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/shared_widgets/app_button/app_button.dart';
import '../../../core/shared_widgets/text/app_text.dart';
import '../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../core/router/router.dart';

@RoutePage()
class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: AppText(
          title: LocaleKeys.education,
          style: AppTextStyle.poppinsBlackW800F24,
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: AppText.full(
              title: LocaleKeys.you_dont_have_any_program_to_subscribe_yet,
              style: AppTextStyle.poppinsBlackW900F28,
              textAlign: TextAlign.center,
            )..modifyStyle(
                  modifiedStyle: TextStyle(
                fontSize: 24.sp,
              )),
          ),
          Gap(20.h),
          AppButton.basic(
            onTap: () {
              context.router.push(EducationDetailsRoute(fullAccess: true));
            },
            title: LocaleKeys.get_started,
            appButtonConfig: AppButtonConfig(
              width: 200.w,
              borderRadius: 70.r,
            ),
          )
        ],
      ),
    );
  }
}
