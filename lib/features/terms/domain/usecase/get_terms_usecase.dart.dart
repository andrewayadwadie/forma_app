import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../data/models/terms_model.dart';
import '../repositories/base_terms_repository.dart';

@injectable
class GetTermsUsecase extends BaseUseCase<TermsModel, NoParams> {
  final BaseTermsRepository repository;
  GetTermsUsecase({required this.repository});
  @override
  Future<Either<Failure, TermsModel>> call(NoParams params) async {
    return repository.getTerms(params);
  }
}
