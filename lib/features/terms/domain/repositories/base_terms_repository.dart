import 'package:dartz/dartz.dart';
import '../../../../core/usecase/base_usecase.dart';

import '../../../../core/errors/failure.dart';
import '../../data/models/terms_model.dart';

abstract class BaseTermsRepository {
  Future<Either<Failure, TermsModel>> getTerms(NoParams params);
}
