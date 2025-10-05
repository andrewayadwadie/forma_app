import 'package:dartz/dartz.dart';
import '../../../forma/data/models/program-model/program_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../repositories/base_saved_items_repository.dart';

@injectable
class DownloadItemUsecase extends BaseUseCase<bool, DownloadItemParams> {
  final BaseSavedItemsRepository repository;
  DownloadItemUsecase({required this.repository});
  @override
  Future<Either<Failure, bool>> call(DownloadItemParams params) async {
    return repository.downloadItem(params);
  }
}

class DownloadItemParams {
  final ProgramModel programModel;

  DownloadItemParams({required this.programModel});
}
