import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../../forma/data/models/program-model/program_model.dart';

abstract class BaseProgramDetailsRepository {
  Future<Either<Failure, ProgramModel>> showProgramDetails(
      BaseShowItemParam params);
}
