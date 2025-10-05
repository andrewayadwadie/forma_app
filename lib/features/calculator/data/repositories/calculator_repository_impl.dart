import 'package:dartz/dartz.dart';
import '../models/tdee_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/repositories/base_calculator_repository.dart';
import '../../domain/usecase/calculate_tdee_usecase.dart';

@Injectable(as: BaseCalculatorRepository)
class CalculatorRepositoryImpl implements BaseCalculatorRepository {
  @override
  Future<Either<Failure, TdeeModel>> calculateTdee(TdeeParams params) async {
    try {
      // BMR calculation (Mifflin-St Jeor)
      double bmr = 10 * (params.weight) +
          6.25 * (params.height) -
          5 * (params.age) -
          161;

      // TDEE before adjustment
      double tdee = bmr * (params.activityLevels.value) * (params.goal.value);

      // Calculate macros (example: 40% carbs, 30% protein, 30% fat)
      final carbCalories = tdee * 0.4;
      final proteinCalories = tdee * 0.3;
      final fatCalories = tdee * 0.3;
      TdeeModel tdeeModel = TdeeModel(
        calories: tdee.round(),
        carbs: (carbCalories / 4).round(),
        protein: (proteinCalories / 4).round(),
        fat: (fatCalories / 9).round(),
      );
      return Right(tdeeModel);
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
/*
@override
Future<Either<Failure, TdeeModel>> calculateTdee(TdeeParams params) async {
  // BMR calculation (Mifflin-St Jeor)
  double bmr = 10 * (params.weight) + 6.25 * (params.height) - 5 * (params.age) - 161;

  // TDEE before adjustment
  double tdee = bmr * (params.activityLevels.value) * (params.goal.value);

  // Determine macronutrient ratios based on carb preference
  double carbPercent;
  double proteinPercent = 0.3; // Default protein percentage
  double fatPercent;

  switch (params.carbPreference) {
    case CarbPreference.low:
      carbPercent = 0.2; // 20% carbs
      fatPercent = 0.5; // 50% fat
      break;
    case CarbPreference.high:
      carbPercent = 0.5; // 50% carbs
      fatPercent = 0.2; // 20% fat
      break;
    case CarbPreference.moderate:
    default:
      carbPercent = 0.4; // 40% carbs
      fatPercent = 0.3; // 30% fat
      break;
  }

  // Calculate macros
  final carbCalories = tdee * carbPercent;
  final proteinCalories = tdee * proteinPercent;
  final fatCalories = tdee * fatPercent;

  TdeeModel tdeeModel = TdeeModel(
    calories: tdee.round(),
    carbs: (carbCalories / 4).round(),     // 1g carb = 4 kcal
    protein: (proteinCalories / 4).round(), // 1g protein = 4 kcal
    fat: (fatCalories / 9).round(),       // 1g fat = 9 kcal
  );

  return Right(tdeeModel);
}
*/
