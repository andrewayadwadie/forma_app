import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../../forma/data/models/program-model/program_model.dart';
import '../repositories/base_program_details_repository.dart';

@injectable
class GetPackageDetailsUsecase
    extends BaseUseCase<ProgramModel, BaseShowItemParam> {
  final BaseProgramDetailsRepository _repository;
  GetPackageDetailsUsecase(this._repository);
  @override
  Future<Either<Failure, ProgramModel>> call(BaseShowItemParam params) async {
    return _repository.showProgramDetails(params);
  }
}
