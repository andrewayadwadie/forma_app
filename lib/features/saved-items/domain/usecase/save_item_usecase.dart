import 'package:dartz/dartz.dart';
import '../../../forma/data/models/program-model/program_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../repositories/base_saved_items_repository.dart';

@injectable
class SaveItemUsecase extends BaseUseCase<bool, SaveItemParams> {
  final BaseSavedItemsRepository repository;
  SaveItemUsecase({required this.repository});
  @override
  Future<Either<Failure, bool>> call(SaveItemParams params) async {
    return repository.saveItem(params);
  }
}

class SaveItemParams {
  final ProgramModel programModel;

  SaveItemParams({required this.programModel});
}
