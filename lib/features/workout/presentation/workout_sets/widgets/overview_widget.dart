import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_story_presenter/flutter_story_presenter.dart';
import '../../../../../core/di/injection.dart';

import '../../../../subscriptions/data/models/subscription-model/subscription_workout_completed.dart';
import '../../../data/models/exercise-model/exercise_model.dart';
import 'package:gap/gap.dart';
import '../../../../../core/constants/app_icons.dart';

import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/translations.g.dart';
import '../../../data/models/day-model/day_model.dart';
import '../../../data/models/workout-model/workout_set_model.dart';
import '../bloc/overview/overview_bloc.dart';
import 'overview_bottom_banner_widget.dart';
import 'overview_item_widget.dart';
import 'superset_label_widget.dart';

class OverViewWidget extends StatelessWidget {
  const OverViewWidget({
    super.key,
    this.story,
    required this.day,
    required this.currentStoryCuirctIndex,
    required this.currentStoryExerciseIndex,
    required this.currentStorySetIndex,
    required this.storyController,
    required this.onOpenSheet,
    required this.onOverviewGoNext,
    required this.onOverviewGoPrevious,
    required this.subscriptionWorkoutCompleted,
    required this.subscriptionId,
    required this.stories,
  });

  final DayModel day;
  final dynamic story;
  final VoidCallback? onOpenSheet;
  final VoidCallback onOverviewGoNext;
  final VoidCallback onOverviewGoPrevious;
  final int currentStoryCuirctIndex;
  final int currentStoryExerciseIndex;
  final int currentStorySetIndex;
  final FlutterStoryController storyController;
  final List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted;
  final String subscriptionId;
  final List<SetModel> stories;

  @override
  Widget build(BuildContext context) {
    return PositionedDirectional(
      end: 0,
      start: 0,
      bottom: 0,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.black.withValues(alpha: 0.8),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(28.r),
            topRight: Radius.circular(28.r),
          ),
        ),
        child: GestureDetector(
          onTap: () async {
            onOpenSheet!();
            await showModalBottomSheet(
              context: context,
              enableDrag: true,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (ctx) {
                return BlocProvider<OverviewBloc>.value(
                  value: getIt.get<OverviewBloc>(),
                  child: BlocBuilder<OverviewBloc, OverviewState>(
                    builder: (context, state) {
                      return AnimatedPadding(
                        padding: EdgeInsets.only(
                            bottom: MediaQuery.of(context).viewInsets.bottom),
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        child: Container(
                          width: MediaQuery.sizeOf(context).width,
                          height: MediaQuery.sizeOf(context).height * 0.8,
                          decoration: BoxDecoration(
                            color: AppColors.black,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(16.r),
                            ),
                          ),
                          child: Column(
                            children: [
                              Gap(20.h),
                              //! title
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20.w),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    AppText(
                                      title: LocaleKeys.overview,
                                      style: AppTextStyle.poppinsWhiteW800F14,
                                    ),
                                    Container(
                                      width: 40.w,
                                      height: 40.w,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color(0xffFE12AC)
                                            .withValues(alpha: 0.2),
                                      ),
                                      child: IconWidget(
                                        iconConfig: IconConfig(
                                          onTap: () => Navigator.pop(ctx),
                                          name: AppIcons.arrowDownwardIcon,
                                          padding: EdgeInsets.all(8),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Gap(20.h),
                              Expanded(
                                child: Stack(
                                  children: [
                                    PositionedDirectional(
                                      end: 20.w,
                                      start: 20.w,
                                      top: 0,
                                      bottom: 100.h,
                                      child: SingleChildScrollView(
                                        child: Column(
                                          children: List.generate(
                                            day.circuits.length,
                                            (curciuitIndex) {
                                              return Container(
                                                padding: EdgeInsets.all(5.r),
                                                margin: EdgeInsets.only(
                                                  bottom: 20.h,
                                                  top: 15.h,
                                                ),
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: day
                                                            .circuits[
                                                                curciuitIndex]
                                                            .isNormalSet
                                                        ? Colors.transparent
                                                        : AppColors
                                                            .primaryColor,
                                                    width: 2,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.r),
                                                ),
                                                child: Stack(
                                                  clipBehavior: Clip.none,
                                                  children: [
                                                    Column(
                                                      children: List.generate(
                                                        day
                                                            .circuits[
                                                                curciuitIndex]
                                                            .exerciseList
                                                            .length,
                                                        (exerciseIndex) {
                                                          ExerciseModel exercise = day
                                                                  .circuits[
                                                                      curciuitIndex]
                                                                  .exerciseList[
                                                              exerciseIndex];
                                                          // Inside the circuits generator
                                                          context
                                                              .read<
                                                                  OverviewBloc>()
                                                              .add(OverviewEvent
                                                                  .calculateStates(
                                                                subscriptionWorkoutCompleted:
                                                                    subscriptionWorkoutCompleted,
                                                                currentStoryCuirctIndex:
                                                                    currentStoryCuirctIndex,
                                                                currentStoryExerciseIndex:
                                                                    currentStoryExerciseIndex,
                                                                currentStorySetIndex:
                                                                    currentStorySetIndex,
                                                                totalCircuits:
                                                                    day.circuits
                                                                        .length,
                                                                exercisesPerCircuit: day
                                                                    .circuits
                                                                    .map((c) => c
                                                                        .exerciseList
                                                                        .length)
                                                                    .toList(),
                                                                setsLengths: {
                                                                  for (int i =
                                                                          0;
                                                                      i <
                                                                          day.circuits
                                                                              .length;
                                                                      i++)
                                                                    for (int j =
                                                                            0;
                                                                        j <
                                                                            day
                                                                                .circuits[
                                                                                    i]
                                                                                .exerciseList
                                                                                .length;
                                                                        j++)
                                                                      '${i}_$j': day
                                                                          .circuits[
                                                                              i]
                                                                          .exerciseList[
                                                                              j]
                                                                          .sets
                                                                          .length
                                                                },
                                                                weekNumber: story
                                                                    .weekNumber,
                                                                dayNumber:
                                                                    day.number ??
                                                                        0,
                                                              ));

                                                          return OverViewItemWidget(
                                                            overviewTopTitleItemTitle:
                                                                exercise.name ??
                                                                    "",
                                                            overviewTopTitleItemRestTime:
                                                                exercise.restInSeconds ??
                                                                    0,
                                                            overviewTopTitleItemSetsCounts:
                                                                exercise.sets,
                                                            // Use the map to get the states for this specific exercise
                                                            overviewTopTitleItemStates:
                                                                state.allStates[
                                                                        '${curciuitIndex}_$exerciseIndex'] ??
                                                                    [],
                                                            logsHistoryWidgetDescription:
                                                                exercise.description ??
                                                                    "",
                                                            logsHistoryWidgetSetsCounts:
                                                                exercise.sets,
                                                            logsHistoryWidgetStates:
                                                                state.allStates[
                                                                        '${curciuitIndex}_$exerciseIndex'] ??
                                                                    [],
                                                            weights: state
                                                                        .allWeights[
                                                                    '${curciuitIndex}_$exerciseIndex'] ??
                                                                [],
                                                            circuitIndex:
                                                                curciuitIndex,
                                                            exerciseIndex:
                                                                exerciseIndex,
                                                            weekNumber: story
                                                                .weekNumber,
                                                            dayNumber:
                                                                day.number ?? 0,
                                                            subscriptionId:
                                                                subscriptionId,

                                                            exerciseList: day
                                                                .circuits[
                                                                    curciuitIndex]
                                                                .exerciseList,
                                                            circuitStates:
                                                                List.generate(
                                                              day.circuits
                                                                  .length,
                                                              (curciuitIndex) =>
                                                                  List.generate(
                                                                day
                                                                    .circuits[
                                                                        curciuitIndex]
                                                                    .exerciseList
                                                                    .length,
                                                                (exerciseIndex) {
                                                                  return state.allStates[
                                                                          '${curciuitIndex}_$exerciseIndex'] ??
                                                                      [];
                                                                },
                                                              )
                                                                      .expand(
                                                                          (e) =>
                                                                              e)
                                                                      .toList(),
                                                            ),
                                                            storyController:
                                                                storyController,
                                                            stories: stories,
                                                            subscriptionWorkoutCompleted:
                                                                subscriptionWorkoutCompleted,
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                    //! superSet Widget
                                                    if (!day
                                                        .circuits[curciuitIndex]
                                                        .isNormalSet)
                                                      SupersetLabelWidget(),
                                                  ],
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                    //! bottom banner
                                    OverviewBottomBanner(
                                      story: story,
                                      onOverviewGoNext: () {
                                        onOverviewGoNext();
                                        Navigator.pop(ctx);
                                      },
                                      onOverviewGoPrevious: () {
                                        onOverviewGoPrevious();
                                        Navigator.pop(ctx);
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                title: LocaleKeys.overview,
                style: AppTextStyle.interWhiteW500F14,
              ),
              Container(
                width: 50.w,
                height: 50.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xffFE12AC).withValues(alpha: 0.2),
                ),
                child: IconWidget(
                  iconConfig: IconConfig(
                    name: AppIcons.arrowUpwarIcon,
                    padding: EdgeInsets.all(8),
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
