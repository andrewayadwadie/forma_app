import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../data/models/program-model/program_model.dart';
import '../repositories/base_forma_repository.dart';

@injectable
class GetFormaProgramsUsecase
    extends BaseUseCase<List<ProgramModel>, NoParams> {
  final BaseFormaRepository repository;
  GetFormaProgramsUsecase({required this.repository});
  @override
  Future<Either<Failure, List<ProgramModel>>> call(NoParams params) async {
    return await repository.getFormaProgramsList(params);
  }
}
