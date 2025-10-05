import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../../workout/data/models/day-model/day_model.dart';
import '../repositories/base_saved_items_repository.dart';

@injectable
class GetSavedItemsListUsecase extends BaseUseCase<List<DayModel>, NoParams> {
  final BaseSavedItemsRepository repository;
  GetSavedItemsListUsecase({required this.repository});
  @override
  Future<Either<Failure, List<DayModel>>> call(NoParams params) async {
    return repository.getSavedItemsList(params);
  }
}
