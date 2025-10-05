part of 'log_weight_bloc.dart';

@freezed
class LogWeightEvent with _$LogWeightEvent {
  const factory LogWeightEvent.started(
    List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted,
    int weekNumber,
    int dayNumber,
    int circuitIndex,
    int workoutIndex,
    List<int> reps,
    int setsLength,
    List<ExerciseModel> exerciseList,
  ) = _Started;

  const factory LogWeightEvent.updateWeight(int index, int weight) =
      _UpdateWeight;

  const factory LogWeightEvent.updateStates() = _UpdateStates;

  const factory LogWeightEvent.submitWeights(
    int weekNumber,
    int dayNumber,
    int circuitIndex,
    int workoutIndex,
    String subscriptionId,
  ) = _SubmitWeights;
}
