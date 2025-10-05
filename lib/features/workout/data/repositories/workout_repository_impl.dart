import 'package:dartz/dartz.dart';

import 'package:forma/core/errors/failure.dart';
import 'package:forma/core/extentions/exception_extentions.dart';

import 'package:forma/features/workout/data/models/progress/progress_response_model.dart';

import 'package:forma/features/workout/domain/usecase/update_workout_progress_usecase.dart';

import '../../domain/repositories/base_workout_repository.dart';
import 'package:injectable/injectable.dart';

import '../datasources/base_workout_datasource.dart';

@Injectable(as: BaseWorkoutRepository)
class WorkoutRepositoryImpl implements BaseWorkoutRepository {
  final BaseWorkoutDataSource _dataSource;

  WorkoutRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, ProgressResponseModel>> updateWorkoutProgress(
      ProgressParams params) async {
    try {
      final responseModel = await _dataSource.updateWorkoutProgres(params);
      ProgressResponseModel progressResponseModel =
          ProgressResponseModel.fromJson(responseModel);

      return Right(progressResponseModel);
    } on Exception catch (e) {
      return e.handleException<ProgressResponseModel>();
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
