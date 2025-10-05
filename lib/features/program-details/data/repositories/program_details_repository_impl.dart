// ignore_for_file: unused_field

import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/extentions/exception_extentions.dart';
import '../../../../core/usecase/base_usecase.dart';
import 'package:injectable/injectable.dart';

import '../../../forma/data/models/program-model/program_model.dart';

import '../../domain/repositories/base_program_details_repository.dart';
import '../datasources/base_program_details_datasource.dart';

@Injectable(as: BaseProgramDetailsRepository)
class ProgramDetailsRepositoryImpl implements BaseProgramDetailsRepository {
  final BaseProgramDetailsDataSource _dataSource;
  ProgramDetailsRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, ProgramModel>> showProgramDetails(
      BaseShowItemParam params) async {
    try {
      final responseModel = await _dataSource.showPackage(params);
      // final responseModel = DummyData.dummyPackage;

      return Right(ProgramModel.fromJson(responseModel));
    } on Exception catch (e) {
      return e.handleException<ProgramModel>();
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
