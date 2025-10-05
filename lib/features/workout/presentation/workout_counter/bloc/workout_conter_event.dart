part of 'workout_conter_bloc.dart';

@freezed
class WorkoutCounterEvent with _$WorkoutCounterEvent {
  const factory WorkoutCounterEvent.startCountdown() = StartCountdown;
  const factory WorkoutCounterEvent.tick() = Tick;
}
