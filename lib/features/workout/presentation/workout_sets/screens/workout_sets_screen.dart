// ignore_for_file: library_private_types_in_public_api

import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_story_presenter/flutter_story_presenter.dart';
import 'package:forma/core/theme/app_colors.dart';

import '../../../../../core/di/injection.dart';
import '../../../../../core/enums/workout_set_state.dart';
import '../../../../../core/router/router.dart';
import '../../../../subscriptions/data/models/subscription-model/subscription_model.dart';
import '../../../../subscriptions/presentation/bloc/subscriptions_bloc.dart';
import '../../../data/models/day-model/day_model.dart';

import '../../../data/models/workout-model/workout_set_model.dart';
import '../bloc/story_status/story_status_bloc.dart';
import '../bloc/workout_story/workout_story_bloc.dart';
import 'video_player_screen.dart';

@RoutePage()
class WorkoutSetsScreen extends StatefulWidget {
  const WorkoutSetsScreen({super.key, required this.day});
  final DayModel day;
  @override
  _WorkoutSetsScreenState createState() => _WorkoutSetsScreenState();
}

class _WorkoutSetsScreenState extends State<WorkoutSetsScreen> {
  final FlutterStoryController _flutterStoryController =
      FlutterStoryController();
  int _currentStoryIndex = 0; // Track the current story index

  @override
  Widget build(BuildContext context) {
    //! get first user subscription
    return BlocSelector<SubscriptionsBloc, SubscriptionsState,
        List<SubscriptionModel>>(selector: (subscriptionState) {
      return subscriptionState.subscriptions;
    }, builder: (context, subscriptionState) {
      if (subscriptionState.isEmpty ||
          subscriptionState.first.package == null) {
        return SizedBox();
      } else {
        return BlocProvider<WorkoutStoryBloc>(
          create: (context) => getIt.get<WorkoutStoryBloc>()
            ..add(
                WorkoutStoryEvent.setStoriesSetsModels(subscriptionState.first))
            ..add(WorkoutStoryEvent.getTotalNumberOfSets(widget.day)),
          child: BlocProvider<StoryStatusBloc>(
            create: (context) => getIt.get<StoryStatusBloc>()
              ..add(StoryStatusEvent.startTimer()),
            child: Scaffold(
              resizeToAvoidBottomInset: true,
              body: BlocBuilder<WorkoutStoryBloc, WorkoutStoryState>(
                  builder: (context, state) {
                if (state.stories.isEmpty) {
                  return const Center(
                      child:
                          CircularProgressIndicator()); // Show loading indicator
                }
                // Get the initial story index
                final int initialStoryIndex = getInitialStoryIndex(
                    state.stories, subscriptionState.first);

                return FlutterStoryPresenter(
                  flutterStoryController: _flutterStoryController,
                  initialIndex: initialStoryIndex,
                  onStoryChanged: (index) {
                    _currentStoryIndex =
                        index; // Update the current story index
                    if (state.isPaused) {
                      //! make story play at start of the story
                      context
                          .read<WorkoutStoryBloc>()
                          .add(WorkoutStoryEvent.changeStoryStatus(false));
                      _flutterStoryController.play();
                    }
                  },
                  items: List.generate(
                    state.stories.length,
                    (index) {
                      return StoryItem(
                          storyItemType: StoryItemType.custom,
                          duration: state.stories[index].stroyType ==
                                  StroyType.setType
                              ? Duration(days: 20)
                              : Duration(
                                  seconds:
                                      state.stories[index].restInSeconds ?? 0),
                          customWidget: (storyController, audioPlayer) {
                            return FullScreenVideoPlayer(
                              subscriptionId: subscriptionState.first.id,
                              videoUrl:
                                  state.stories[index].exerciseVideoUrl ?? "",
                              isRepeated: true,
                              storyController: storyController,
                              storyIndex: index,
                              totalNumberOfSets: state.totalNumberOfSets ?? 0,
                              isFinish: state.isFinish,
                              day: widget.day,
                              storyStatus: _flutterStoryController.storyStatus,
                              onOverviewGoNext: () {
                                _goToNextExercise(state.stories, index);
                              },
                              onOverviewGoPrevious: () {
                                _goToPreviousExercise(state.stories, index);
                              },
                              onPlayAndPause: () {
                                if (_flutterStoryController
                                    .storyStatus.isPause) {
                                  _flutterStoryController.play();
                                } else {
                                  _flutterStoryController.pause();
                                }
                              },
                              isPaused: state.isPaused,
                              onNextStory: () => storyController!.next(),
                              onPreviousStory: () =>
                                  storyController!.previous(),
                              onChangeFinishStatus: () => context
                                  .read<WorkoutStoryBloc>()
                                  .add(WorkoutStoryEvent.changeFinishStatus(
                                      !state.isFinish)),
                              programName:
                                  subscriptionState.first.package?.name ?? "",
                              subscriptionWorkoutCompleted:
                                  subscriptionState.first.workoutsCompleted ??
                                      [],
                              stories: state.stories,
                            );
                          });
                    },
                  ),
                  onCompleted: () async {
                    context
                        .read<StoryStatusBloc>()
                        .add(const StoryStatusEvent.stopTimer());
                    context.router.push(
                      FinishWorkoutRoute(
                        day: widget.day,
                        weekNumber:
                            "${state.stories[_currentStoryIndex].weekNumber ?? 0}",
                        dayNumber:
                            '${state.stories[_currentStoryIndex].dayNumber ?? 0}',
                        programName: '${subscriptionState.first.package!.name}',
                        storyStatusBloc: context
                            .read<StoryStatusBloc>(), // Pass the bloc instance
                      ),
                    );
                  },
                  storyViewIndicatorConfig: StoryViewIndicatorConfig(
                    activeColor: AppColors.primaryColor,
                    backgroundDisabledColor: AppColors.grey,
                    backgroundCompletedColor: AppColors.primaryColor,
                  ),
                );
              }),
            ),
          ),
        );
      }
    });
  }

  int getInitialStoryIndex(
      List<SetModel> stories, SubscriptionModel subscription) {
    //! Get the last completed workout from the workoutsCompleted list
    final lastCompletedWorkout = subscription.workoutsCompleted?.last;

    if (lastCompletedWorkout == null) {
      //! If no completed workouts exist, start from the first story
      return 0;
    }

    if (lastCompletedWorkout.sets == null ||
        lastCompletedWorkout.sets!.isEmpty) {
      //! If sets are empty, start from the first story
      return 0;
    }

    //! Loop through the stories to find a match
    for (int i = 0; i < stories.length; i++) {
      final story = stories[i];

      //! Match the story with the last completed workout data
      if (story.dayNumber == lastCompletedWorkout.dayNumber &&
          story.weekNumber == lastCompletedWorkout.weekNumber &&
          story.cuircuitIndex == lastCompletedWorkout.circuitIndex &&
          story.exerciseIndex == lastCompletedWorkout.workoutIndex) {
        //! Check if the setNumber matches the last completed set
        final lastCompletedSetNumber =
            lastCompletedWorkout.sets?.last.setNumber;
        if (story.setNumber == lastCompletedSetNumber) {
          return i; //! Return the index of the matching story
        }
      }
    }

    //! Default to the first story if no match is found
    return 0;
  }

//! Method to jump to the next exercise
  void _goToNextExercise(List<SetModel> stories, int currentIndex) {
    for (int i = currentIndex + 1; i < stories.length; i++) {
      if (stories[i].stroyType == StroyType.setType &&
          stories[i].exerciseIndex != stories[currentIndex].exerciseIndex) {
        _flutterStoryController
            .jumpTo(i); //! Jump to the first set of the next exercise
        break;
      }
    }
  }

  //! Method to jump to the previous exercise
  void _goToPreviousExercise(List<SetModel> stories, int currentIndex) {
    for (int i = currentIndex - 1; i >= 0; i--) {
      if (stories[i].stroyType == StroyType.setType &&
          stories[i].exerciseIndex != stories[currentIndex].exerciseIndex) {
        _flutterStoryController
            .jumpTo(i); //! Jump to the first set of the previous exercise
        break;
      }
    }
  }

  // @override
  // void dispose() {
  //   _flutterStoryController.dispose();
  //   super.dispose();
  // }
}
