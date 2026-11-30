import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../bottom-tabs/bottom_tabs.dart';
import 'calculate_card_builder.dart';
import '../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../../core/shared_widgets/app_button/app_button.dart';

class MacrosListBuilder extends StatelessWidget {
  const MacrosListBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(20.h),
        AppText(
            title: LocaleKeys.your_macros,
            style: AppTextStyle.poppinsBlackW900F18),
        Gap(10.h),
        Container(
          width: 360.w,
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: AppColors.primaryColor,
                width: 3,
              )),
          child: Column(
            children: [
              Row(children: [
                AppText(
                  title: LocaleKeys.your_last_calculate_on,
                  style: AppTextStyle.poppinsBlackW400F10,
                ),
                Spacer(),
                AppText(
                  title: "12 May 2024",
                  style: AppTextStyle.poppinsBlackW600F10,
                ),
              ]),
              Gap(5.h),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                CalculateCardBuilder(
                  title: LocaleKeys.calories,
                  color: Color(0xffFE646F),
                  icon: AppIcons.caloriesIcon,
                  number: "1950",
                  unit: LocaleKeys.cal_per_day,
                ),
                CalculateCardBuilder(
                  title: LocaleKeys.carbs,
                  color: Color(0xffD1A788),
                  icon: AppIcons.carbsIcon,
                  number: "216",
                  unit: LocaleKeys.grams_per_day,
                ),
                CalculateCardBuilder(
                  title: LocaleKeys.fat,
                  color: Color(0xff8CBF44),
                  icon: AppIcons.fatIcon,
                  number: "46",
                  unit: LocaleKeys.grams_per_day,
                ),
                CalculateCardBuilder(
                  title: LocaleKeys.protein,
                  color: Color(0xffFEC007),
                  icon: AppIcons.proteinIcon,
                  number: "231",
                  unit: LocaleKeys.grams_per_day,
                )
              ]),
              Gap(15.h),
              AppButton.outline(
                title: LocaleKeys.log_new_weight,
                onTap: () {
                  tabsRouter?.setActiveIndex(4);
                },
                appButtonConfig: AppButtonConfig(
                  backgroundColor: AppColors.white,
                  width: MediaQuery.sizeOf(context).width,
                  borderRadius: 16.r,
                  textStyle: AppTextStyle.interPrimaryW800F16,
                ),
              ),
              Gap(15.h),
            ],
          ),
        ),
      ],
    );
  }
}
