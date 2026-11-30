// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:forma/core/shared_widgets/media/rounded_image.dart';
import 'package:forma/core/shared_widgets/text/app_text.dart';
import 'package:forma/features/workout/presentation/workout_sets/bloc/story_status/story_status_bloc.dart';
import 'package:share_plus/share_plus.dart';

import 'package:gap/gap.dart';
import 'package:gif/gif.dart';

import '../../../core/constants/app_icons.dart';
import '../../../core/router/router.dart';
import '../../../core/shared_widgets/app_button/app_button.dart';
import '../../../core/shared_widgets/app_toast.dart';
import '../../../core/shared_widgets/text/app_text_style_enum.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/media_utils.dart';
import '../../../generated/translations.g.dart';
import '../data/models/day-model/day_model.dart';

@RoutePage()
class FinishWorkoutScreen extends StatefulWidget {
  const FinishWorkoutScreen({
    super.key,
    required this.weekNumber,
    required this.dayNumber,
    required this.programName,
    required this.day,
    required this.storyStatusBloc,
  });

  final String weekNumber;
  final String dayNumber;
  final String programName;
  final DayModel day;
  final StoryStatusBloc storyStatusBloc;

  @override
  State<FinishWorkoutScreen> createState() => _FinishWorkoutScreenState();
}

class _FinishWorkoutScreenState extends State<FinishWorkoutScreen>
    with TickerProviderStateMixin {
  late GifController _gifController;

  @override
  void initState() {
    _gifController = GifController(vsync: this);
    widget.storyStatusBloc.add(const StoryStatusEvent.stopTimer());
    super.initState();
  }

  // Method to format total time in seconds to "MM: SS min"
  String _formatTotalTime(int totalTimeInSeconds) {
    final minutes = (totalTimeInSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalTimeInSeconds % 60).toString().padLeft(2, '0');
    return "$minutes:$seconds ";
  }

  // Method to format the current date
  String _formatCurrentDate() {
    final now = DateTime.now();
    return DateFormat('MMM dd, yyyy').format(now); // Example: "Mar 17, 2025"
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocProvider.value(
        value: widget.storyStatusBloc,
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            leadingWidth: 75.w,
            actions: [
              GestureDetector(
                onTap: () => context.router.back(),
                child: AppText(
                    title: LocaleKeys.done,
                    style: AppTextStyle.interPrimaryW800F16),
              ),
              Gap(20.w)
            ],
            leading: AppButton.icon(
              iconConfig: IconConfig(
                name: AppIcons.iosArrowBackIcon,
              ),
              appButtonConfig: AppButtonConfig(
                  padding: EdgeInsets.zero,
                  elevation: 0,
                  width: 75.w,
                  backgroundColor: Colors.transparent,
                  margin: EdgeInsetsDirectional.only(start: 10.w),
                  textStyle: AppTextStyle.interBlueW400F15),
              title: tr(LocaleKeys.back),
              onTap: () {
                context.router.back();
              },
            ),
            automaticallyImplyLeading: false,
          ),
          backgroundColor: AppColors.white,
          body: Stack(
            children: [
              //! Animated gif
              Align(
                alignment: Alignment.center,
                child: Gif(
                  controller: _gifController,
                  image: AssetImage(AppIcons.celebrate),
                  autostart: Autostart.once,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
              PositionedDirectional(
                end: 20.w,
                start: 20.w,
                top: 20.h,
                child: Gif(
                  controller: _gifController,
                  image: AssetImage(AppIcons.checkGifIcon),
                  autostart: Autostart.once,
                  width: 200.w,
                  height: 200.h,
                ),
              ),
              //! workout complete
              PositionedDirectional(
                end: 20.w,
                start: 20.w,
                top: 220.h,
                child: RoundedCachedImage(
                    model: RoundedCachedImageModel(
                        imageType: ImageTypes.svg,
                        url: AppIcons.workoutComplete)),
              ),
              //! workout complete week and day
              PositionedDirectional(
                top: 350.h,
                end: 20.w,
                start: 20.w,
                child: Center(
                  child: AppText.full(
                    title:
                        "${LocaleKeys.week} ${widget.weekNumber}, ${LocaleKeys.day} ${widget.dayNumber}",
                    style: AppTextStyle.poppinsBlackW800F32,
                  )..modifyStyle(
                      modifiedStyle: TextStyle(fontStyle: FontStyle.italic)),
                ),
              ),
              //! program name
              PositionedDirectional(
                end: 20.w,
                start: 20.w,
                top: 410.h,
                child: Center(
                  child: AppText(
                    title: widget.programName,
                    style: AppTextStyle.interBlackW700F16,
                    isTranslated: false,
                  ),
                ),
              ),
              //! total time and Date
              PositionedDirectional(
                end: 60.w,
                start: 60.w,
                top: 480.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        AppText(
                          title: LocaleKeys.totalTime,
                          style: AppTextStyle.interBlackW400F14,
                        ),
                        BlocBuilder<StoryStatusBloc, StoryStatusState>(
                            builder: (context, statusState) {
                          return AppText(
                            title: _formatTotalTime(statusState
                                .elapsedTime), // Use formatted total time
                            style: AppTextStyle.interBlackW700F16,
                          );
                        }),
                      ],
                    ),
                    Column(
                      children: [
                        AppText(
                          title: LocaleKeys.date,
                          style: AppTextStyle.interBlackW400F14,
                        ),
                        AppText(
                          title:
                              _formatCurrentDate(), // Use formatted current date
                          style: AppTextStyle.interBlackW700F16,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              //! share without selfie
              PositionedDirectional(
                end: 20.w,
                start: 20.w,
                bottom: 130.h,
                child: AppButton.basic(
                  title: tr(LocaleKeys.shareWithoutSelfie),
                  onTap: () async {
                    final result = await Share.share("""
         Workout Completed 
          ${widget.programName}  
          ${LocaleKeys.week} ${widget.weekNumber}, ${LocaleKeys.day} ${widget.dayNumber}   
                    """);

                    if (result.status == ShareResultStatus.success) {
                      AppToast.showSuccessToast(
                          context, LocaleKeys.workoutShareSuccess);
                      context.router.back();
                    } else if (result.status == ShareResultStatus.unavailable) {
                      AppToast.showErrorToast(
                          context, LocaleKeys.workoutShareError);
                    }
                  },
                  appButtonConfig: AppButtonConfig(
                    textStyle: AppTextStyle.interBlackW700F16,
                    borderRadius: 20.r,
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    backgroundColor: AppColors.primaryColor,
                  ),
                ),
              ),
              //! share with selfie
              PositionedDirectional(
                end: 20.w,
                start: 20.w,
                bottom: 60.h,
                child: AppButton.basic(
                  title: tr(LocaleKeys.shareWithSelfie),
                  onTap: () async {
                    File? selfieFile =
                        await MediaUtils.getImage(useCamera: true);
                    if (selfieFile != null) {
                      final result = await Share.shareXFiles(
                          [XFile(selfieFile.path)],
                          text: 'Workout Completed ');

                      if (result.status == ShareResultStatus.success) {
                        AppToast.showSuccessToast(
                            context, LocaleKeys.workoutShareSuccess);
                        context.router
                            .replace(WorkoutSetsRoute(day: widget.day));
                      } else if (result.status ==
                          ShareResultStatus.unavailable) {
                        AppToast.showErrorToast(
                            context, LocaleKeys.workoutShareError);
                      }
                    }
                  },
                  appButtonConfig: AppButtonConfig(
                    textStyle: AppTextStyle.interBlackW700F16,
                    borderRadius: 20.r,
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    backgroundColor: AppColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
