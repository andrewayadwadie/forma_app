part of 'workout_conter_bloc.dart';

@freezed
class WorkoutCounterState with _$WorkoutCounterState {
  const factory WorkoutCounterState({
    @Default(3) int counter,
    @Default(false) bool isCountdownComplete,
  }) = _WorkoutCounterState;
}
