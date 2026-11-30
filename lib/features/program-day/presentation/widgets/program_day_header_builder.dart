import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../core/storage/hive_helper.dart';
import '../../../video-player/video_player_screen.dart';
import '../../../workout/data/models/day-model/day_model.dart';

class ProgramDayHeaderBuilder extends StatelessWidget {
  const ProgramDayHeaderBuilder(
      {super.key, required this.day, required this.onProgress});
  final Function(int, int) onProgress;
  final DayModel day;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.7,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter, // 0deg equivalent
          end: Alignment.bottomCenter, // 180deg equivalent
          colors: [
            Colors.black.withValues(alpha: 0.2), // rgba(0, 0, 0, 0.2)
            Colors.black.withValues(alpha: 0.06), // rgba(0, 0, 0, 0.06)
            Colors.black, // #000000
          ],
          stops: [0.0, 0.5371, 1.0], // Match the CSS percentages
        ),
      ),
      child: SafeArea(
        child: Stack(
          children: [
            VideoPlayerScreen(
              videoUrl: day.video ?? "",
              isFullScreen: false,
            ),
            BackAndVideoTimeBuilder(),
            PositionedDirectional(
              top: MediaQuery.sizeOf(context).height * 0.4,
              child: Container(
                width: MediaQuery.sizeOf(context).width,
                height: MediaQuery.sizeOf(context).height * 0.4,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter, // Start at the top
                    end: Alignment.bottomCenter, // End at the bottom
                    colors: [
                      Colors.transparent, // rgba(0, 0, 0, 0)
                      Colors.black, // #000000
                    ],
                    stops: [0.1, 0.8], // Positions of colors
                  ),
                ),
                child: Column(
                  children: [
                    AppText.full(
                      title: day.name ?? "",
                      style: AppTextStyle.poppinsWhiteW800F24,
                      textAlign: TextAlign.center,
                    )..modifyStyle(
                          modifiedStyle: TextStyle(
                        height: 1.2,
                        fontSize: 20.sp,
                      )),
                    Gap(5.h),
                    AppText.full(
                      title: "${tr(LocaleKeys.day)} ${day.number}",
                      style: AppTextStyle.poppinsWhiteW800F44,
                      textAlign: TextAlign.center,
                    )..modifyStyle(
                          modifiedStyle: TextStyle(
                        height: 1,
                      )),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 10.h,
              child: Container(
                width: MediaQuery.sizeOf(context).width,
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 65.w,
                      height: 65.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Color(0xffFE12AC).withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: GestureDetector(
                        onTap: () {},
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppText(
                              title: "${day.durationInMinutes}",
                              style: AppTextStyle.interWhiteW700F12,
                            ),
                            Gap(2.h),
                            AppText(
                              title: LocaleKeys.min,
                              style: AppTextStyle.interWhiteW700F12,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      width: 65.w,
                      height: 65.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Color(0xffFE12AC).withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: GestureDetector(
                        onTap: () {},
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconWidget(
                              iconConfig: IconConfig(
                                name: AppIcons.downloadIcon,
                                width: 20.w,
                                height: 20.w,
                                onTap: () async {
                                  await getIt
                                      .get<HiveHelper>()
                                      .saveDatDetails(day, onProgress);
                                },
                              ),
                            ),
                            Gap(2.h),
                            AppText(
                              title: LocaleKeys.download,
                              style: AppTextStyle.interWhiteW700F12,
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class BackAndVideoTimeBuilder extends StatelessWidget {
  const BackAndVideoTimeBuilder({super.key});

  Color get videoTimeBackgroundColor => AppColors.white.withValues(alpha: 0.2);

  AppTextStyle get videoTimeTextStyle => AppTextStyle.interWhiteW400F17;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AppButton.icon(
          iconConfig: IconConfig(
            name: AppIcons.iosArrowBackIcon,
            color: AppColors.white,
            quarterTurns: context.locale.languageCode == "ar" ? 2 : 0,
          ),
          appButtonConfig: AppButtonConfig(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 11.h),
            backgroundColor: Colors.transparent,
            elevation: 0,
            width: 30.w,
            textStyle: AppTextStyle.interWhiteW400F17,
          ),
          // title: tr(LocaleKeys.back),
          onTap: () {
            context.router.maybePopTop();
          },
        ),
        Spacer(),
        Container(
          width: 75.w,
          height: 35.h,
          margin: EdgeInsetsDirectional.only(end: 14.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30.r),
            color: videoTimeBackgroundColor,
          ),
          alignment: Alignment.center,
          child: AppText(
            title: "00:48",
            style: videoTimeTextStyle,
          )..modifyStyle(modifiedStyle: TextStyle(height: 2)),
        ),
        IconWidget(
            iconConfig: IconConfig(
          name: AppIcons.bookMarkIcon,
        )),
        Gap(14.w),
      ],
    );
  }
}
