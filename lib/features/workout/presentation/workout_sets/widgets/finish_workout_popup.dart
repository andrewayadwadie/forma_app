import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/router/router.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../data/models/day-model/day_model.dart';
import '../bloc/story_status/story_status_bloc.dart';

class FinishWorkoutPopupWidget extends StatelessWidget {
  const FinishWorkoutPopupWidget({
    super.key,
    required this.day,
    required this.weekNumber,
    required this.dayNumber,
    required this.programName,
  });
  final DayModel day;
  final String weekNumber;
  final String dayNumber;
  final String programName;
  @override
  Widget build(BuildContext context) {
    return PositionedDirectional(
      end: 12.w,
      start: 12.w,
      bottom: 170.h,
      child: GestureDetector(
        onTap: () {},
        child: Container(
          alignment: Alignment.center,
          height: 140.h,
          padding: context.locale == Locale("en")
              ? EdgeInsets.only(left: 45.w)
              : EdgeInsets.only(right: 45.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            color: AppColors.white.withValues(alpha: 0.3),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppButton.basic(
                onTap: () {
                  context.router.maybePop();
                },
                title: "Discard Workout",
                appButtonConfig: AppButtonConfig(
                    textStyle: AppTextStyle.interBlackW700F14,
                    borderRadius: 25.r,
                    padding: EdgeInsets.zero,
                    backgroundColor: Colors.white),
              ),
              Gap(10.h),
              AppButton.basic(
                  title: "Finish",
                  onTap: () {
                    context.router.push(FinishWorkoutRoute(
                      day: day,
                      weekNumber: weekNumber,
                      dayNumber: dayNumber,
                      programName: programName,
                      storyStatusBloc: context.read<StoryStatusBloc>(),
                    ));
                  },
                  rightIcon: true,
                  appButtonConfig: AppButtonConfig(
                    textStyle: AppTextStyle.interWhiteW700F14,
                    borderRadius: 25.r,
                    padding: EdgeInsets.zero,
                  ),
                  iconConfig: IconConfig(name: AppIcons.correct)),
            ],
          ),
        ),
      ),
    );
  }
}
