import 'dart:developer';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/enums/workout_set_state.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../data/models/workout-model/workout_set_model.dart';

class OverviewBottomBanner extends StatelessWidget {
  const OverviewBottomBanner({
    super.key,
    required this.story,
    required this.onOverviewGoNext,
    required this.onOverviewGoPrevious,
  });
  final SetModel story;
  final VoidCallback onOverviewGoNext;
  final VoidCallback onOverviewGoPrevious;

  @override
  Widget build(BuildContext context) {
    return PositionedDirectional(
      end: 0,
      start: 0,
      bottom: 0,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
        alignment: Alignment.center,
        height: 90.h,
        decoration: BoxDecoration(
            color: AppColors.black, borderRadius: BorderRadius.circular(28.r)),
        child: GestureDetector(
          onTap: () {
            log("story exercise index ${story.exerciseIndex}");
          },
          child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                //! image
                Container(
                    width: 80.w,
                    height: 65.h,
                    margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      image: DecorationImage(
                        image: NetworkImage(
                            "https://images.unsplash.com/photo-1609899464726-209befaac5bc?q=80&w=1374&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Icon(
                      Icons.info_outlined,
                      color: AppColors.white,
                      size: 25.sp,
                    )),
                //! title and reps
                Expanded(
                  child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                  Gap(5.h),
                  AppText(
                    title: story.stroyType == StroyType.setType
                        ? story.exerciseName ?? ""
                        : "Rest",
                    style: AppTextStyle.interWhiteW500F14,
                  ),
                  Gap(4.h),
                  AppText(
                    title: "${story.setRepCount} Reps",
                    style: AppTextStyle.interWhiteW400F14,
                  ),
                                      ],
                                    ),
                ),
                //! left and right arrows
                Expanded(
                    child: Container(
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            IconWidget(
                                iconConfig: IconConfig(
                                    onTap: onOverviewGoPrevious,
                                    name: AppIcons.overviewLeftArrow,
                                    isCircle: true,
                                    padding: EdgeInsets.all(8))),
                            IconWidget(
                                iconConfig: IconConfig(
                                    onTap: onOverviewGoNext,
                                    name: AppIcons.overviewRightArrow,
                                    isCircle: true,
                                    padding: EdgeInsets.all(8))),
                          ],
                        ))),
              ]),
        ),
      ),
    );
  }
}
