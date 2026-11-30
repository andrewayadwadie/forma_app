import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/translations.g.dart';

class FormaQuizAppBar extends StatelessWidget implements PreferredSizeWidget {
  const FormaQuizAppBar({super.key, this.step, this.stepsCounts});
  final int? step;
  final int? stepsCounts;
  @override
  Widget build(BuildContext context) {
    return AppBar(
      shadowColor: AppColors.white,
      scrolledUnderElevation: 0,
      elevation: 0,
      leadingWidth: 85.w,
      leading: AppButton.icon(
        iconConfig: IconConfig(
          name: AppIcons.iosArrowBackIcon,
          quarterTurns: context.locale.languageCode == "ar" ? 2 : 0,
        ),
        appButtonConfig: AppButtonConfig(
            margin: EdgeInsetsDirectional.only(start: 10.w),
            padding: EdgeInsets.zero,
            backgroundColor: AppColors.white,
            elevation: 0,
            width: 75.w,
            textStyle: AppTextStyle.interBlueW400F15),
        title: tr(LocaleKeys.back),
        onTap: () {
          context.router.maybePopTop();
        },
      ),
      actions: [
        if (step != null && stepsCounts != null)
          Container(
            margin: EdgeInsetsDirectional.only(end: 10.w),
            child: AppText(
              title: "$step ~ $stepsCounts",
              style: AppTextStyle.poppinsBlackW500F17,
            ),
          )
      ],
      centerTitle: true,
      title: AppText(
        title: LocaleKeys.help_me_decide,
        style: AppTextStyle.poppinsBlackW500F17,
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(60.h);
}
