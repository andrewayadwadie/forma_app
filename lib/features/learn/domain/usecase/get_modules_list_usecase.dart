import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../data/models/module_model.dart';
import '../repositories/base_learn_repository.dart';

@injectable
class GetModulesListUseCase
    extends BaseUseCase<List<ModuleModel>, GetModulesListParams> {
  final BaseLearnRepository repository;
  GetModulesListUseCase({required this.repository});
  @override
  Future<Either<Failure, List<ModuleModel>>> call(
      GetModulesListParams params) async {
    return await repository.getModulesList(params);
  }
}

class GetModulesListParams extends Equatable {
  const GetModulesListParams();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
