part of 'switch_bloc.dart';

@freezed
class SwitchEvent with _$SwitchEvent {
  const factory SwitchEvent.started() = _Started;
  const factory SwitchEvent.switchToWorkout(int workoutIndex) =
      _SwitchToWorkout;
  const factory SwitchEvent.goToSetIndex(
    int dayNumber,
    int weekNumber,
    int circuitIndex,
    int workoutIndex, // Fix typo from wrokoutIndex to workoutIndex
    List<SetModel> workoutSetsModels,
    BuildContext logContext,
    BuildContext switchContext,
    FlutterStoryController? storyController,
  ) = _GoToSetIndex;
}
