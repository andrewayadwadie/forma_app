import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../data/models/progress/progress_response_model.dart';
import '../repositories/base_workout_repository.dart';

@injectable
class UpdateWorkoutProgressUsecase
    extends BaseUseCase<ProgressResponseModel, ProgressParams> {
  final BaseWorkoutRepository repository;
  UpdateWorkoutProgressUsecase({required this.repository});
  @override
  Future<Either<Failure, ProgressResponseModel>> call(
      ProgressParams params) async {
    return repository.updateWorkoutProgress(params);
  }
}

class ProgressParams {
  final String subscriptionId;
  final int weekNumber;
  final int dayNumber;
  final int circuitIndex;
  final int workoutIndex;
  final bool isCompleted;
  final List<SetParams> sets;

  ProgressParams({
    required this.subscriptionId,
    required this.weekNumber,
    required this.dayNumber,
    required this.circuitIndex,
    required this.workoutIndex,
    required this.isCompleted,
    required this.sets,
  });

  Map<String, dynamic> toJson() => {
        'weekNumber': weekNumber,
        'dayNumber': dayNumber,
        'circuitIndex': circuitIndex,
        'workoutIndex': workoutIndex,
        'isCompleted': isCompleted,
        'sets': sets.map((set) => set.toJson()).toList(),
      };
}

class SetParams {
  final int setNumber;
  final int reps;
  final int weight;

  SetParams({
    required this.setNumber,
    required this.reps,
    required this.weight,
  });

  factory SetParams.fromJson(Map<String, dynamic> json) => SetParams(
        setNumber: json['setNumber'] as int,
        reps: json['reps'] as int,
        weight: json['weight'],
      );

  Map<String, dynamic> toJson() => {
        'setNumber': setNumber,
        'reps': reps,
        'weight': weight,
      };
}
