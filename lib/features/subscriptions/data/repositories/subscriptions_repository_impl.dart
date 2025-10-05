// ignore_for_file: unused_field

import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/extentions/exception_extentions.dart';
import '../datasources/base_subscriptions_datasource.dart';
import '../models/subscription-model/subscription_model.dart';
import '../../domain/usecase/subscripe_to_package_usecase.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/storage/secure_storage.dart';
import '../../../../core/storage/storage_keys.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../domain/repositories/base_subscriptions_repository.dart';

@Injectable(as: BaseSubscriptionsRepository)
class SubscriptionsRepositoryImpl implements BaseSubscriptionsRepository {
  final BaseSubscriptionsDataSource _dataSource;
  final SecureStorage _secureStorage;
  SubscriptionsRepositoryImpl(this._dataSource, this._secureStorage);
  @override
  Future<Either<Failure, List<SubscriptionModel>>> getUserSubscriptionslist(
      NoParams params) async {
    try {
      String? id = await _secureStorage.getValue(StorageKeys.userId);
      if (id == null) {
        return Right([]);
      } else {
        final responseModel = await _dataSource.getUserSubscriptionslist(id);
        // List<SubscriptionModel> subscriptionModel =
        //     List<SubscriptionModel>.from(responseModel['subscriptions']
        //         .map((x) => SubscriptionModel.fromJson(x)));

        //  final responseModel = DummyData.dummySub;
        List<SubscriptionModel> subscriptionModel =
            List<SubscriptionModel>.from(responseModel['subscriptions']
                .map((x) => SubscriptionModel.fromJson(x)));

        return Right(subscriptionModel);
      }
    } on Exception catch (e) {
      return e.handleException<List<SubscriptionModel>>();
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, SubscriptionModel>> subscripeToPackage(
      SubscripeToPackageParams params) {
    // TODO: implement subscripeToPackage
    throw UnimplementedError();
  }
  // Implement abstract methods here
}
