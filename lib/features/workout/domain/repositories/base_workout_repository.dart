import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../../data/models/progress/progress_response_model.dart';
import '../usecase/update_workout_progress_usecase.dart';

abstract class BaseWorkoutRepository {
  Future<Either<Failure, ProgressResponseModel>> updateWorkoutProgress(
      ProgressParams params);
}
