import '../../domain/usecase/update_workout_progress_usecase.dart';

abstract class BaseWorkoutDataSource {
  Future updateWorkoutProgres(ProgressParams params);
}
