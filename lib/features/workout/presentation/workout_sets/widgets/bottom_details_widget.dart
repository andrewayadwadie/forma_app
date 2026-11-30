import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_story_presenter/flutter_story_presenter.dart';
import '../../../../../core/di/injection.dart';
import '../../../../../core/enums/workout_set_state.dart';
import '../../../../../core/router/router.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/translations.g.dart';
import '../../../../subscriptions/data/models/subscription-model/subscription_workout_completed.dart';
import '../../../../subscriptions/data/models/subscription-model/supscrition_set.dart';
import '../../../data/models/exercise-model/exercise_model.dart';
import '../../../data/models/workout-model/workout_set_model.dart';
import '../bloc/log_weight/log_weight_bloc.dart';
import 'log_weight_widget.dart';

class BottomDetailsWidget extends StatelessWidget {
  const BottomDetailsWidget({
    super.key,
    required this.instruction,
    required this.videoUrl,
    required this.reps,
    required this.weight,
    required this.logWeightExercise,
    required this.subscriptionWorkoutCompleted,
    required this.currentStoryCuirctIndex,
    required this.currentStoryExerciseIndex,
    required this.currentStorySetIndex,
    required this.curciuitIndex,
    required this.exerciseIndex,
    required this.weekNumber,
    required this.dayNumber,
    required this.setsLength,
    required this.exerciseList,
    required this.storyController,
    required this.stories,
    required this.subscriptionId,
  });
  final List<SetModel> stories;
  final List<ExerciseModel> exerciseList;
  final List<String> instruction;
  final String videoUrl;
  final int reps;
  final int weight;
  final ExerciseModel logWeightExercise;
  final List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted;
  final int currentStoryCuirctIndex;
  final int currentStoryExerciseIndex;
  final int currentStorySetIndex;
  final int curciuitIndex;
  final int exerciseIndex;
  final int weekNumber;
  final int dayNumber;
  final int setsLength;
  final FlutterStoryController? storyController;
  final String subscriptionId;

  List<WrokoutSetState> getWorkoutSetStates({
    required List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
    required int currentStoryCuirctIndex,
    required int currentStoryExerciseIndex,
    required int currentStorySetIndex,
    required int curciuitIndex,
    required int exerciseIndex,
    required int weekNumber,
    required int dayNumber,
    required int setsLength,
  }) {
    List<WrokoutSetState> states = [];

    for (int i = 0; i < setsLength; i++) {
      // Check if the set matches any item in subscriptionWorkoutCompleted
      final isCompleted = subscriptionWorkoutCompleted.any((completedWorkout) =>
          completedWorkout.weekNumber == weekNumber &&
          completedWorkout.dayNumber == dayNumber &&
          completedWorkout.circuitIndex == curciuitIndex &&
          completedWorkout.workoutIndex == exerciseIndex &&
          completedWorkout.sets!.any((setItem) => setItem.setNumber == i + 1));

      if (curciuitIndex == currentStoryCuirctIndex &&
          exerciseIndex == currentStoryExerciseIndex &&
          i == currentStorySetIndex) {
        states.add(WrokoutSetState.now); // Current story index
      } else if (isCompleted) {
        states.add(WrokoutSetState.done); // Set is completed
      } else {
        states.add(WrokoutSetState.pending); // Set is pending
      }
    }

    return states;
  }

  List<List<WrokoutSetState>> getCircuitSetStates({
    required List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
    required int currentStoryCuirctIndex,
    required int currentStoryExerciseIndex,
    required int currentStorySetIndex,
    required int weekNumber,
    required int dayNumber,
    required List<int> setsLengths,
    required int circuitLength,
  }) {
    List<List<WrokoutSetState>> circuitStates = [];

    for (int circuitIndex = 0; circuitIndex < circuitLength; circuitIndex++) {
      for (int exerciseIndex = 0;
          exerciseIndex < setsLengths.length;
          exerciseIndex++) {
        circuitStates.add(
          getWorkoutSetStates(
            subscriptionWorkoutCompleted: subscriptionWorkoutCompleted,
            currentStoryCuirctIndex: currentStoryCuirctIndex,
            currentStoryExerciseIndex: currentStoryExerciseIndex,
            currentStorySetIndex: currentStorySetIndex,
            curciuitIndex: circuitIndex,
            exerciseIndex: exerciseIndex,
            weekNumber: weekNumber,
            dayNumber: dayNumber,
            setsLength: setsLengths[exerciseIndex],
          ),
        );
      }
    }

    return circuitStates;
  }

  List<int> getWorkoutSetWeights({
    required List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
    required int curciuitIndex,
    required int exerciseIndex,
    required int weekNumber,
    required int dayNumber,
    required int setsLength,
  }) {
    List<int> weights = [];

    for (int i = 0; i < setsLength; i++) {
      // Check if the set matches any item in subscriptionWorkoutCompleted
      final matchedWorkout = subscriptionWorkoutCompleted.firstWhere(
        (completedWorkout) =>
            completedWorkout.weekNumber == weekNumber &&
            completedWorkout.dayNumber == dayNumber &&
            completedWorkout.circuitIndex == curciuitIndex &&
            completedWorkout.workoutIndex == exerciseIndex &&
            completedWorkout.sets!.any((setItem) => setItem.setNumber == i + 1),
        orElse: () => SubscriptionWorkoutCompleted(id: ""),
      );

      // Get the weight of the matched set or default to 0
      final weight = matchedWorkout.sets
              ?.firstWhere(
                (setItem) => setItem.setNumber == i + 1,
                orElse: () => SubscriptionSet(
                  id: "",
                ),
              )
              .weight ??
          0;

      weights.add(weight);
    }

    return weights;
  }

  @override
  Widget build(BuildContext context) {
    return PositionedDirectional(
      end: 20.w,
      start: 20.w,
      bottom: 80.h,
      child: Container(
        height: 70.h,
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            //! Reps
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(
                  title: "$reps",
                  style: AppTextStyle.interWhiteW700F30,
                  isTranslated: false,
                ),
                AppText(
                  title: LocaleKeys.reps,
                  style: AppTextStyle.interWhiteW400F14,
                ),
              ],
            ),
            //! Story weight that came from Story Bloc
            GestureDetector(
              onTap: () async {
                await showModalBottomSheet(
                    context: context,
                    // enableDrag: true,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (ctx) {
                      return BlocProvider<LogWeightBloc>(
                        create: (ctx) => getIt.get<LogWeightBloc>(),
                        child: LogWeightWidget(
                          subscriptionId: subscriptionId,
                          ctx: ctx,
                          storyController: storyController,
                          exerciseList: exerciseList,
                          exercise: logWeightExercise,
                          subscriptionWorkoutCompleted:
                              subscriptionWorkoutCompleted,
                          weekNumber: weekNumber,
                          dayNumber: dayNumber,
                          circuitIndex: curciuitIndex,
                          workoutIndex: exerciseIndex,
                        ),
                      );
                    });
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  //!weight that came from story bloc
                  AppText(
                    title: weight == 0 ? "--" : "$weight",
                    style: AppTextStyle.interWhiteW700F30,
                    isTranslated: false,
                  ),
                  AppText(
                    title: LocaleKeys.kg_weight,
                    style: AppTextStyle.interWhiteW400F14,
                  ),
                ],
              ),
            ),
            //! video button
            GestureDetector(
                onTap: () {
                  context.router.push(SetVideoRoute(videoUrl: videoUrl));
                },
                child: Container(
                  alignment: Alignment.center,
                  width: 100.w,
                  height: 50.h,
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(32.r),
                  ),
                  child: AppText(
                    title: LocaleKeys.video,
                    style: AppTextStyle.poppinsWhiteW800F14,
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
