import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../core/router/router.dart';

class ProgressButtonsBuilder extends StatelessWidget {
  const ProgressButtonsBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppButton.basic(
          onTap: () {
            context.pushRoute(CompareProgressRoute());
          },
          title: LocaleKeys.compare,
          appButtonConfig: AppButtonConfig(
            width: 160.w,
            borderRadius: 20.r,
            textStyle: AppTextStyle.interWhiteW800F16,
          ),
        ),
        Gap(10.w),
        AppButton.basic(
          onTap: () {
            context.pushRoute(AddPhotoProgressRoute());
          },
          title: LocaleKeys.add_photo_progress,
          appButtonConfig: AppButtonConfig(
            width: 160.w,
            textStyle: AppTextStyle.interWhiteW800F12,
            borderRadius: 20.r,
          ),
        ),
      ],
    );
  }
}
