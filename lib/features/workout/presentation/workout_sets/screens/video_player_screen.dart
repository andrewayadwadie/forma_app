import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_story_presenter/flutter_story_presenter.dart';

import '../../../../../core/theme/app_colors.dart';
import 'package:gap/gap.dart';
import 'package:video_player/video_player.dart';

import '../../../../../core/enums/workout_set_state.dart';
import '../../../../subscriptions/data/models/subscription-model/subscription_workout_completed.dart';
import '../../../data/models/day-model/day_model.dart';
import '../../../data/models/exercise-model/exercise_model.dart';
import '../../../data/models/workout-model/workout_set_model.dart';

import '../bloc/story_status/story_status_bloc.dart';

import '../bloc/workout_story/workout_story_bloc.dart';
import '../widgets/bottom_details_widget.dart';
import '../widgets/circular_progress_widget.dart';
import '../widgets/finish_workout_popup.dart';
import '../widgets/open_popup_button_widget.dart';
import '../widgets/overview_widget.dart';
import '../widgets/play_pause_button_widget.dart';
import '../widgets/rest_widget.dart';
import '../widgets/set_title_widget.dart';
import '../widgets/workout_left_arrow_widget.dart';
import '../widgets/workout_right_arrow_widget.dart';

class FullScreenVideoPlayer extends StatefulWidget {
  final String videoUrl;
  final bool isRepeated;
  final FlutterStoryController? storyController;

  final int totalNumberOfSets;
  final int storyIndex;
  final bool isFinish;
  final bool isPaused;
  final DayModel day;
  final VoidCallback onChangeFinishStatus;
  final VoidCallback onNextStory;
  final VoidCallback onPreviousStory;
  final VoidCallback onPlayAndPause;
  final VoidCallback onOverviewGoNext;
  final VoidCallback onOverviewGoPrevious;
  final StoryAction storyStatus;

  final String programName;

  final List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted;
  final String subscriptionId;
  final List<SetModel> stories;

  const FullScreenVideoPlayer({
    super.key,
    required this.videoUrl,
    required this.isRepeated,
    required this.storyController,
    required this.totalNumberOfSets,
    required this.isFinish,
    required this.day,
    required this.onChangeFinishStatus,
    required this.onNextStory,
    required this.onPreviousStory,
    required this.onPlayAndPause,
    required this.storyStatus,
    required this.isPaused,
    required this.programName,
    required this.onOverviewGoNext,
    required this.onOverviewGoPrevious,
    required this.subscriptionWorkoutCompleted,
    required this.subscriptionId,
    required this.storyIndex,
    required this.stories,
  });

  @override
  _FullScreenVideoPlayerState createState() => _FullScreenVideoPlayerState();
}

class _FullScreenVideoPlayerState extends State<FullScreenVideoPlayer> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
//TODO: check if the videoUrl is valid and not empty
    // _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
    _controller = VideoPlayerController.networkUrl(Uri.parse(
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4"))
      ..setLooping(widget.isRepeated)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      });
  }

  void _togglePlayPause() {
    if (_controller.value.isPlaying) {
      _controller.pause();
      // Pause the timer when the video is paused
    } else {
      _controller.play();
      // Resume the timer when the video is played
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WorkoutStoryBloc, WorkoutStoryState>(
        builder: (context, state) {
      SetModel story = state.stories[widget.storyIndex];
      return Scaffold(
        backgroundColor: AppColors.black,
        body: Stack(
          children: [
            //! Video Player
            story.stroyType == StroyType.setType
                ? SizedBox(
                    width: double.infinity,
                    height: double.infinity,
                    child: VideoPlayer(_controller),
                  )
                : RestWidget(
                    onRestEnd: () => widget.storyController!.next(),
                    duration: Duration(seconds: story.restInSeconds ?? 0),
                  ),
            //! Top Data
            PositionedDirectional(
              top: 70.h,
              start: 18.w,
              end: 18.w,
              child: Container(
                alignment: Alignment.topCenter,
                width: double.infinity,
                height: 70.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SetTitle(
                      setNumber: story.currentSetIndex ?? 0,
                      totalNumberOfSets: widget.totalNumberOfSets,
                      title: story.exerciseName ?? "",
                    ),
                    Gap(130.w),
                    if (story.stroyType == StroyType.setType)
                      PlayPauseButton(onTap: () {
                        _togglePlayPause();
                        widget.onPlayAndPause();
                      }),
                    CircularProgressIndicatorWithTimer(
                      currentSet: story.currentSetIndex ?? 0,
                      totalSets: widget.totalNumberOfSets,
                    ),
                  ],
                ),
              ),
            ),
            //! Left Arrow Button
            WorkoutLeftArrowWidget(
              onTap: widget.onPreviousStory,
            ),
            //! Right Arrow Button
            WorkoutRightArrowWidget(onTap: widget.onNextStory),

            //! Finish Workout Popup
            widget.isFinish
                ? FinishWorkoutPopupWidget(
                    day: widget.day,
                    weekNumber: "${story.weekNumber ?? 0}",
                    dayNumber: "${story.dayNumber ?? 0}",
                    programName: widget.programName,
                  )
                : SizedBox.shrink(),

            //! Open Popup Button
            OpenPopupButton(
              isFinish: widget.isFinish,
              onChangeFinishStatus: widget.onChangeFinishStatus,
            ),
            //! Bottom Details
            story.stroyType == StroyType.setType
                ? BottomDetailsWidget(
                    storyController: widget.storyController,
                    instruction: story.instructions,
                    videoUrl: story.exerciseVideoUrl ?? "",
                    reps: story.setRepCount ?? 0,
                    ////////////////////////////////////////
                    subscriptionId: widget.subscriptionId,
                    stories: state.stories,
                    weight: story.weight ?? 0,
                    logWeightExercise: widget
                        .day
                        .circuits[story.cuircuitIndex ?? 0]
                        .exerciseList[story.exerciseIndex ?? 0],
                    subscriptionWorkoutCompleted:
                        widget.subscriptionWorkoutCompleted,
                    currentStoryCuirctIndex: story.cuircuitIndex ?? 0,
                    currentStoryExerciseIndex: story.exerciseIndex ?? 0,
                    currentStorySetIndex: story.currentSetIndex ?? 0,
                    curciuitIndex: story.cuircuitIndex ?? 0,
                    exerciseIndex: story.exerciseIndex ?? 0,
                    weekNumber: story.weekNumber ?? 0,
                    dayNumber: story.dayNumber ?? 0,
                    exerciseList: widget
                        .day.circuits[story.cuircuitIndex ?? 0].exerciseList,
                    setsLength: widget.day.circuits[story.cuircuitIndex ?? 0]
                        .exerciseList[story.exerciseIndex ?? 0].sets.length,
                  )
                : SizedBox.shrink(),
            //! overVirew button
            OverViewWidget(
              currentStoryCuirctIndex: story.cuircuitIndex ?? 0,
              currentStoryExerciseIndex: story.exerciseIndex ?? 0,
              currentStorySetIndex: story.currentSetIndex ?? 0,
              story: story,
              storyController: widget.storyController!,
              onOverviewGoNext: widget.onOverviewGoNext,
              onOverviewGoPrevious: widget.onOverviewGoPrevious,
              onOpenSheet: () {
                widget.storyController!.pause();
                context
                    .read<StoryStatusBloc>()
                    .add(StoryStatusEvent.changeStoryStatus(true));
              },
              day: widget.day,
              subscriptionWorkoutCompleted: widget.subscriptionWorkoutCompleted,
              subscriptionId: widget.subscriptionId,
              stories: widget.stories,
            )
          ],
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
