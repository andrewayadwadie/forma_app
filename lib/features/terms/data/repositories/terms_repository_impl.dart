import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/extentions/exception_extentions.dart';
import '../../../../core/usecase/base_usecase.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repositories/base_terms_repository.dart';
import '../datasources/base_terms_datasource.dart';
import '../models/terms_model.dart';

@Injectable(as: BaseTermsRepository)
class TermsRepositoryImpl implements BaseTermsRepository {
  final BaseTermsDataSource _dataSource;

  TermsRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, TermsModel>> getTerms(NoParams params) async {
    try {
      final responseModel = await _dataSource.getPolicyAndTerms();
      TermsModel termsModel = TermsModel.fromJson(responseModel['data']);

      return Right(termsModel);
    } on Exception catch (e) {
      return e.handleException<TermsModel>();
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
