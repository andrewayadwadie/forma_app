part of 'overview_bloc.dart';

@freezed
class OverviewEvent with _$OverviewEvent {
  const factory OverviewEvent.started() = _Started;

  const factory OverviewEvent.calculateStates({
    required List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
    required int currentStoryCuirctIndex,
    required int currentStoryExerciseIndex,
    required int currentStorySetIndex,
    required int totalCircuits,
    required List<int> exercisesPerCircuit,
    required Map<String, int> setsLengths,
    required int weekNumber,
    required int dayNumber,
  }) = _CalculateStates;

  const factory OverviewEvent.updateStateByIndex({
    required int circuitIndex,
    required int exerciseIndex,
    required int index,
    required int weight,
  }) = _UpdateStateByIndex;

  const factory OverviewEvent.submitWeights(
    int weekNumber,
    int dayNumber,
    int circuitIndex,
    int workoutIndex,
    String subscriptionId,
    int reps,
    int weight,
    int setNumber,
  ) = _SubmitWeights;
}
