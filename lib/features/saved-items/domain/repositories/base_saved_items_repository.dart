import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';

import '../../../workout/data/models/day-model/day_model.dart';
import '../usecase/dowload_item_usecase.dart';
import '../usecase/save_item_usecase.dart';

abstract class BaseSavedItemsRepository {
  Future<Either<Failure, bool>> saveItem(SaveItemParams params);
  Future<Either<Failure, bool>> downloadItem(DownloadItemParams params);
  Future<Either<Failure, List<DayModel>>> getDownloadedItemsList(
      NoParams params);
  Future<Either<Failure, List<DayModel>>> getSavedItemsList(NoParams params);
}
