part of 'workout_story_bloc.dart';

@freezed
class WorkoutStoryEvent with _$WorkoutStoryEvent {
  const factory WorkoutStoryEvent.setStoriesSetsModels(
      SubscriptionModel subscription) = _SetStoriesSetsModels;
  const factory WorkoutStoryEvent.getTotalNumberOfSets(DayModel day) =
      _GetTotalNumberOfSets;
  const factory WorkoutStoryEvent.changeFinishStatus(bool isFinish) =
      _ChangeFinishStatus;
  const factory WorkoutStoryEvent.changeStoryStatus(bool isPaused) =
      _ChangeStoryStatus;
  const factory WorkoutStoryEvent.updateSetWeight(int index, int weight) =
      _UpdateSetWeight;
}
