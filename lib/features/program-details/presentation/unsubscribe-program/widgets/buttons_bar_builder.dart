import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/translations.g.dart';
import 'subscribe_sheet.dart';

class ProgramDetailsButtonsBarBuilder extends StatelessWidget {
  const ProgramDetailsButtonsBarBuilder({super.key});
  double width(BuildContext context) {
    return ((MediaQuery.sizeOf(context).width) / 2) - 20.w;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: 20.h,
        horizontal: 10.w,
      ),
      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        AppButton.basic(
          onTap: () {},
          title: LocaleKeys.try_free_trial,
          appButtonConfig: AppButtonConfig(
            width: width(context),
            border: BorderSide(color: AppColors.primaryColor, width: 1),
            backgroundColor: Colors.transparent,
            textStyle: AppTextStyle.interPrimaryW700F16,
          ),
        ),
        Gap(20.w),
        AppButton.basic(
            appButtonConfig: AppButtonConfig(
              width: width(context),
              textStyle: AppTextStyle.interWhiteW700F12,
            ),
            onTap: () {
              showSubscribeSheet(context);
            },
            title: LocaleKeys.subscribe),
      ]),
    );
  }
}
