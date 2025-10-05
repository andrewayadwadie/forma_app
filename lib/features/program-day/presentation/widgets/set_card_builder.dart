import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../core/router/router.dart';
import '../../../workout/data/models/exercise-model/exercise_model.dart';

class SetCardBuilder extends StatelessWidget {
  const SetCardBuilder(
      {super.key, required this.exercise, this.isPartOfSuperSet = false});
  final bool isPartOfSuperSet;
  final ExerciseModel exercise;
  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.all(8.w),
        decoration: !isPartOfSuperSet
            ? BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: AppColors.bottomNavBorderColor,
                ))
            : null,
        margin: EdgeInsets.symmetric(vertical: 8.h),
        child: GestureDetector(
          onTap: () =>
              context.router.push(SetVideoRoute(videoUrl: exercise.video)),
          child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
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
                          exercise.image ?? "",
                        ),
                      )),
                  child: IconWidget(
                    iconConfig: IconConfig(
                      name: AppIcons.circlePlayIcon,
                      onTap: () => context.router
                          .push(SetVideoRoute(videoUrl: exercise.video)),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            AppText(
                              title: exercise.name!,
                              style: AppTextStyle.poppinstitleTextColorW400F18,
                            ),
                            Gap(5.w),
                            IconWidget(
                              iconConfig: IconConfig(
                                name: AppIcons.infoIcon,
                              ),
                            ),
                          ],
                        ),
                        Gap(5.h),
                        SizedBox(
                          width: 250.w,
                          child: AppText(
                            title: exercise.description!,
                            // "3 sets of 10 reps, 10 sec pause with 120 sec break",
                            style: AppTextStyle.interBodyTextColorW400F14,
                          )..modifyStyle(
                              modifiedStyle: TextStyle(fontSize: 12.sp)),
                        ),
                        Gap(5.h),
                        SizedBox(
                          width: 250.w,
                          child: Row(
                            children: [
                              ...List.generate(exercise.sets.length, (index) {
                                return Container(
                                  margin: EdgeInsetsDirectional.only(end: 5.w),
                                  width: 24.w,
                                  height: 24.w,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: AppColors.bottomNavBorderColor,
                                      )),
                                  alignment: Alignment.center,
                                  child: AppText(
                                    title: "${exercise.sets[index]}",
                                    style:
                                        AppTextStyle.interBodyTextColoW500F12,
                                  ),
                                );
                              }),
                              Spacer(),
                              AppText(
                                title:
                                    "${exercise.restInSeconds} ${tr(LocaleKeys.sec)}",
                                style: AppTextStyle.interBodyTextColorW400F14,
                              )..modifyStyle(
                                  modifiedStyle: TextStyle(fontSize: 12.sp)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ]),
        ));
  }
}
