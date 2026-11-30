import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_story_presenter/flutter_story_presenter.dart';

import '../../../../../core/enums/workout_set_state.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/translations.g.dart';
import '../../../../subscriptions/data/models/subscription-model/subscription_workout_completed.dart';
import '../../../data/models/exercise-model/exercise_model.dart';
import '../../../data/models/workout-model/workout_set_model.dart';
import 'logs_history_widget.dart';
import 'overview_top_title_item_widget.dart';
import 'switch_workout_widget.dart';

class OverViewItemWidget extends StatelessWidget {
  const OverViewItemWidget({
    super.key,
    required this.overviewTopTitleItemTitle,
    required this.overviewTopTitleItemRestTime,
    required this.overviewTopTitleItemSetsCounts,
    required this.overviewTopTitleItemStates,
    required this.logsHistoryWidgetDescription,
    required this.logsHistoryWidgetSetsCounts,
    required this.logsHistoryWidgetStates,
    required this.weights,
    required this.circuitIndex,
    required this.exerciseIndex,
    required this.weekNumber,
    required this.dayNumber,
    required this.subscriptionId,
    required this.exerciseList,
    required this.circuitStates,
    required this.storyController,
    required this.stories,
    required this.subscriptionWorkoutCompleted,
  });

  final String overviewTopTitleItemTitle;
  final int overviewTopTitleItemRestTime;
  final List<int> overviewTopTitleItemSetsCounts;
  final List<WrokoutSetState> overviewTopTitleItemStates;
  final String logsHistoryWidgetDescription;
  final List<int> logsHistoryWidgetSetsCounts;
  final List<WrokoutSetState> logsHistoryWidgetStates;
  final List<int> weights;
  final int circuitIndex;
  final int exerciseIndex;
  final int weekNumber;
  final int dayNumber;
  final String subscriptionId;
  final List<ExerciseModel> exerciseList;
  final List<List<WrokoutSetState>> circuitStates;
  final FlutterStoryController? storyController;
  final List<SetModel> stories;
  final List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: ExpansionTile(
        shape: RoundedRectangleBorder(
            side: BorderSide(color: AppColors.grey, width: 1),
            borderRadius: BorderRadius.circular(8.r)),
        collapsedShape: RoundedRectangleBorder(
            side: BorderSide(color: AppColors.grey, width: 1),
            borderRadius: BorderRadius.circular(8.r)),
        expandedAlignment: Alignment.center,
        expandedCrossAxisAlignment: CrossAxisAlignment.center,
        tilePadding: EdgeInsets.all(0),
        childrenPadding: EdgeInsets.all(0),
        showTrailingIcon: false,
        collapsedBackgroundColor: AppColors.white.withValues(alpha: 0.1),
        backgroundColor: AppColors.white.withValues(alpha: 0.1),
        title: Container(
            alignment: Alignment.center,
            height: 100.h,
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: OverviewTopTitleItem(
              title: overviewTopTitleItemTitle,
              restTime: overviewTopTitleItemRestTime,
              setsCounts: overviewTopTitleItemSetsCounts,
              states: overviewTopTitleItemStates,
              isExpanded: false,
            )),
        children: [
          Container(
            alignment: Alignment.center,
            height: 300.h,
            width: double.infinity,
            child: Stack(
              children: [
                LogsHistoryWidget(
                  description: logsHistoryWidgetDescription,
                  setsCounts: logsHistoryWidgetSetsCounts,
                  states: logsHistoryWidgetStates,
                  weights: weights,
                  circuitIndex: circuitIndex,
                  exerciseIndex: exerciseIndex,
                  weekNumber: weekNumber,
                  dayNumber: dayNumber,
                  subscriptionId: subscriptionId,
                ),
                //! Switch Exercise Button
                Align(
                  alignment: Alignment.bottomCenter,
                  child: GestureDetector(
                    onTap: () {
                      // Open the modal bottom sheet with SwitchWorkoutWidget
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (ctx) {
                          return SwitchWorkoutWidget(
                            ctx: context,
                            states: overviewTopTitleItemStates,
                            exercise: exerciseList[exerciseIndex],
                            weights: weights,
                            subscriptionWorkoutCompleted:
                                subscriptionWorkoutCompleted,
                            weekNumber: weekNumber,
                            dayNumber: dayNumber,
                            circuitIndex: circuitIndex,
                            workoutIndex: exerciseIndex,
                            exerciseList: exerciseList,
                            circuitStates: circuitStates,
                            storyController: storyController,
                            stories: stories,
                          );
                        },
                      );
                    },
                    child: Container(
                      alignment: Alignment.center,
                      margin: EdgeInsets.only(bottom: 10.h),
                      width: 125.w,
                      height: 30.h,
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(20.r)),
                      child: AppText(
                          title: LocaleKeys.switch_exercise,
                          style: AppTextStyle.poppinsBlackW400F14),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
