import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';

import '../../data/models/module_model.dart';
import '../usecase/get_modules_list_usecase.dart';

abstract class BaseLearnRepository {
  Future<Either<Failure, List<ModuleModel>>> getModulesList(
      GetModulesListParams params);
}
