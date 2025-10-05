// ignore_for_file: unused_field

import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../domain/usecase/save_item_usecase.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/storage/hive_helper.dart';
import '../../../workout/data/models/day-model/day_model.dart';
import '../../domain/repositories/base_saved_items_repository.dart';
import '../../domain/usecase/dowload_item_usecase.dart';
import '../datasources/network/base_saved_items_network_source.dart';

@Injectable(as: BaseSavedItemsRepository)
class BaseSavedItemsRepositoryImpl implements BaseSavedItemsRepository {
  final HiveHelper _hiveHelper;
  final BaseSavedItemsNetworkSource _baseSavedItemsNetworkSource;

  BaseSavedItemsRepositoryImpl(
    this._hiveHelper,
    this._baseSavedItemsNetworkSource,
  );

  @override
  Future<Either<Failure, bool>> downloadItem(DownloadItemParams params) {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<DayModel>>> getDownloadedItemsList(
      NoParams params) async {
    try {
      List<DayModel> programs = await _hiveHelper.getAllDownloadedDaysList();
      return Right(programs);
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<DayModel>>> getSavedItemsList(
      NoParams params) async {
    await Future.delayed(Duration(seconds: 1));
    return Right([]);
  }

  @override
  Future<Either<Failure, bool>> saveItem(SaveItemParams params) {
    throw UnimplementedError();
  }
}
