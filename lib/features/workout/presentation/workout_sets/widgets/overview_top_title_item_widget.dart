import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/enums/workout_set_state.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import 'workout_overview_item_title_widget.dart';

class OverviewTopTitleItem extends StatelessWidget {
  const OverviewTopTitleItem(
      {super.key,
      required this.title,
      required this.restTime,
      required this.setsCounts,
      required this.isExpanded,
      required this.states,
      this.isLogWieght = false,
      this.showArrowButton = true});
  final String title;
  final int restTime;
  final List<int> setsCounts;
  final bool isExpanded;
  final List<WrokoutSetState> states;
  final bool isLogWieght;
  final bool showArrowButton;
  @override
  Widget build(BuildContext context) {
    return Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
      //! image
      Container(
          width: 80.w,
          height: 65.h,
          margin: EdgeInsets.symmetric(vertical: 8),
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
      Gap(12.w),
      //! title
      WorkoutOverviewTitle(
          title: title, setsCounts: setsCounts, states: states),
      //! Rest Timer
      if (!isLogWieght)
        Expanded(
            flex: 4,
            child: Container(
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (showArrowButton)
                    Row(
                      children: [
                        //! Space
                        Expanded(child: SizedBox()),
                        //! bottom arrow
                        Container(
                          decoration: BoxDecoration(
                              color: AppColors.grey300.withValues(alpha: 0.2),
                              shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: Icon(
                            !isExpanded
                                ? Icons.keyboard_arrow_down_outlined
                                : Icons.keyboard_arrow_up_outlined,
                            color: AppColors.white,
                            size: 25.sp,
                          ),
                        ),
                      ],
                    ),
                  Gap(15.h),
                  //! Rest time
                  showArrowButton
                      ? Container(
                          padding: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                              color: AppColors.grey300.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(8.r)),
                          alignment: Alignment.center,
                          width: double.infinity,
                          height: 27.h,
                          child: Row(
                            children: [
                              Icon(Icons.timer_sharp, color: AppColors.white),
                              Gap(5.w),
                              Expanded(
                                child: AppText(
                                  title: "$restTime Sec",
                                  isTranslated: false,
                                  style: AppTextStyle.interWhiteW500F14,
                                ),
                              ),
                            ],
                          ),
                        )
                      : Container(
                          padding: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                              color: AppColors.grey300.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(8.r)),
                          alignment: Alignment.center,
                          width: double.infinity,
                          height: 27.h,
                          child: Row(
                            children: [
                              Icon(
                                Icons.timer_sharp,
                                color: AppColors.white,
                                size: 18.sp,
                              ),
                              Gap(5.w),
                              Expanded(
                                child: AppText(
                                  title: "$restTime Sec",
                                  isTranslated: false,
                                  style: AppTextStyle.interWhiteW500F14,
                                )..modifyStyle(
                                    modifiedStyle: TextStyle(fontSize: 12.sp)),
                              ),
                            ],
                          ),
                        )
                ],
              ),
            )),
    ]);
  }
}
