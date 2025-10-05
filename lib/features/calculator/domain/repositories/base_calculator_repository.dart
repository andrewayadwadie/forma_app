import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../../data/models/tdee_model.dart';
import '../usecase/calculate_tdee_usecase.dart';

abstract class BaseCalculatorRepository {
  Future<Either<Failure, TdeeModel>> calculateTdee(TdeeParams params);
}
