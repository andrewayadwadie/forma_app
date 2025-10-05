import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../data/models/tdee_model.dart';
import '../../presentation/screens/calcultor-steps/enums/activity_levels_enum.dart';
import '../../presentation/screens/calcultor-steps/enums/goal_enum.dart';
import '../repositories/base_calculator_repository.dart';

@injectable
class CalculateTdeeUseCase extends BaseUseCase<TdeeModel, TdeeParams> {
  final BaseCalculatorRepository repository;
  CalculateTdeeUseCase({required this.repository});
  @override
  Future<Either<Failure, TdeeModel>> call(TdeeParams params) async {
    return await repository.calculateTdee(params);
  }
}

class TdeeParams extends Equatable {
  final int age;
  final int weight;
  final int height;
  final ActivityLevelsEnum activityLevels;
  final GoalEnum goal;

  const TdeeParams(
      {required this.age,
      required this.weight,
      required this.height,
      required this.activityLevels,
      required this.goal});
  @override
  // TODO: implement props
  List<Object?> get props => [activityLevels, age, weight, height, goal];
}
