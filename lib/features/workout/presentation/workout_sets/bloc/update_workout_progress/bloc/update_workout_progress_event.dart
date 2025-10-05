part of 'update_workout_progress_bloc.dart';

@freezed
class UpdateWorkoutProgressEvent with _$UpdateWorkoutProgressEvent {
  const factory UpdateWorkoutProgressEvent.started() = _Started;
}