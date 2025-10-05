import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_story_presenter/flutter_story_presenter.dart';
import 'package:forma/core/di/injection.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/enums/workout_set_state.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/translations.g.dart';
import '../../../../subscriptions/data/models/subscription-model/subscription_workout_completed.dart';
import '../../../data/models/exercise-model/exercise_model.dart';
import '../../../data/models/workout-model/workout_set_model.dart';
import '../bloc/switch_bloc/switch_bloc.dart';

import 'overview_top_title_item_widget.dart';

class SwitchWorkoutWidget extends StatelessWidget {
  const SwitchWorkoutWidget({
    super.key,
    required this.ctx,
    required this.states,
    required this.exercise,
    required this.weights,
    required this.subscriptionWorkoutCompleted,
    required this.weekNumber,
    required this.dayNumber,
    required this.circuitIndex,
    required this.workoutIndex,
    required this.exerciseList,
    required this.circuitStates,
    required this.storyController,
    required this.stories,
  });
  final List<SetModel> stories;

  final List<List<WrokoutSetState>> circuitStates;
  final List<ExerciseModel> exerciseList;
  final BuildContext ctx;
  final List<WrokoutSetState> states;
  final ExerciseModel exercise;
  final List<int> weights;
  final List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted;
  final int weekNumber;
  final int dayNumber;
  final int circuitIndex;
  final int workoutIndex;
  final FlutterStoryController? storyController;
  @override
  Widget build(BuildContext context) {
    return BlocProvider<SwitchBloc>(
      create: (context) => getIt.get<SwitchBloc>()
        ..add(SwitchEvent.switchToWorkout(
            workoutIndex)), // Initialize with current workout index
      child: Container(
          width: MediaQuery.sizeOf(context).width,
          height: MediaQuery.sizeOf(context).height * 0.7,
          decoration: BoxDecoration(
            color: AppColors.black,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
          ),
          child:
              BlocBuilder<SwitchBloc, SwitchState>(builder: (context, state) {
            return Column(children: [
              Gap(20.h),
              //! title
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      title: LocaleKeys.switch_workout,
                      style: AppTextStyle.poppinsWhiteW800F14,
                    ),
                    IconWidget(
                        iconConfig: IconConfig(
                            onTap: () => Navigator.pop(context),
                            name: AppIcons.cancelLogWeight,
                            padding: EdgeInsets.all(8))),
                  ],
                ),
              ),
              Gap(20.h),
              Expanded(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  child: SingleChildScrollView(
                    child: Column(
                      children: List.generate(exerciseList.length, (index) {
                        ExerciseModel exerciseModel = exerciseList[index];
                        return GestureDetector(
                          onTap: () {
                            context
                                .read<SwitchBloc>()
                                .add(SwitchEvent.switchToWorkout(index));
                          },
                          child: Container(
                              margin: EdgeInsets.only(bottom: 12.h),
                              alignment: Alignment.center,
                              height: 100.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppColors.white.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8.r),
                                border: state.workoutIndex == index
                                    ? Border.all(
                                        color: AppColors.primaryColor, width: 1)
                                    : Border.all(
                                        color: AppColors.white, width: 1),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  state.workoutIndex == index
                                      ? Container(
                                          height: 16.h,
                                          width: 16.w,
                                          decoration: BoxDecoration(
                                              color: AppColors.white,
                                              border: Border.all(
                                                  color: AppColors.primaryColor,
                                                  width: 3),
                                              shape: BoxShape.circle),
                                        )
                                      : Container(
                                          height: 16.h,
                                          width: 16.w,
                                          decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: AppColors.grey,
                                                  width: 1),
                                              shape: BoxShape.circle),
                                        ),
                                  Gap(10.w),
                                  Expanded(
                                    child: OverviewTopTitleItem(
                                      showArrowButton: false,
                                      isLogWieght: false,
                                      title: exerciseModel.name ?? "",
                                      restTime:
                                          exerciseModel.restInSeconds ?? 0,
                                      setsCounts: exerciseModel.sets,
                                      states: circuitStates[index],
                                      isExpanded: false,
                                    ),
                                  ),
                                ],
                              )),
                        );
                      }),
                    ),
                  ),
                ),
              ),

              GestureDetector(
                onTap: () {
                  context.read<SwitchBloc>().add(SwitchEvent.goToSetIndex(
                      dayNumber,
                      weekNumber,
                      circuitIndex,
                      state
                          .workoutIndex, // Use state.workoutIndex instead of workoutIndex
                      stories,
                      ctx,
                      context,
                      storyController));
                },
                child: Container(
                  alignment: Alignment.center,
                  margin: EdgeInsets.only(
                      bottom: 20.h, top: 28.h, left: 20.w, right: 20.w),
                  height: 40.h,
                  decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(50.r)),
                  child: AppText(
                      title: LocaleKeys.switch_button_text,
                      style: AppTextStyle.interBlackW700F16)
                    ..modifyStyle(
                        modifiedStyle: TextStyle(color: AppColors.white)),
                ),
              )
            ]);
          })),
    );
  }
}
