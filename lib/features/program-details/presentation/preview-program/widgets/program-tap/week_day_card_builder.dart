import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/router/router.dart';
import '../../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../../workout/data/models/day-model/day_model.dart';

class WeekDayCardBuilder extends StatelessWidget {
  const WeekDayCardBuilder({super.key, required this.day});
  final DayModel day;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8.h),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: AppColors.bottomNavBorderColor,
          )),
      child: GestureDetector(
        onTap: () => context.router.push(ProgramDayRoute(day: day)),
        child: Row(
          children: [
            Container(
              width: 80.w,
              height: 65.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18.r),
                  image: DecorationImage(
                    colorFilter: ColorFilter.mode(
                      AppColors.black.withValues(alpha: 0.3),
                      BlendMode.darken,
                    ),
                    image: NetworkImage(
                      day.image!,
                    ),
                  )),
              child: IconWidget(
                iconConfig: IconConfig(
                  name: AppIcons.circlePlayIcon,
                ),
              ),
            ),
            Gap(20.w),
            SizedBox(
              width: 200.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.full(
                    title: (day.name ?? "not_set"),
                    style: AppTextStyle.interTitleTextColorW500F20,
                    maxLines: 1,
                  ),
                  Gap(4.h),
                  AppText(
                    title:
                        "${tr(LocaleKeys.day)} ${day.number}. ${day.durationInMinutes} ${tr(LocaleKeys.mins)}. ${day.numberOfSets} ${tr(LocaleKeys.sets)}",
                    style: AppTextStyle.interBodyTextColorW400F14,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
