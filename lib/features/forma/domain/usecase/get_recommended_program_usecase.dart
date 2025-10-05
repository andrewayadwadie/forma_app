import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/program-model/program_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../repositories/base_forma_repository.dart';

@injectable
class GetRecommendedProgramUsecase
    extends BaseUseCase<ProgramModel, GetRecommendedProgramParams> {
  final BaseFormaRepository repository;
  GetRecommendedProgramUsecase({required this.repository});
  @override
  Future<Either<Failure, ProgramModel>> call(
      GetRecommendedProgramParams params) async {
    return await repository.getRecomanededProgram(params);
  }
}

class GetRecommendedProgramParams extends Equatable {
  const GetRecommendedProgramParams();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}
