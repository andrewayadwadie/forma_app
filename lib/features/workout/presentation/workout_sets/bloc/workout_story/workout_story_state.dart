part of 'workout_story_bloc.dart';

@freezed
class WorkoutStoryState with _$WorkoutStoryState {
  const factory WorkoutStoryState({
    @Default([]) List<SetModel> stories,
    int? totalNumberOfSets,
    @Default(false) bool isFinish,
    @Default(false) bool isPaused,
  }) = _WorkoutStoryState;
}
