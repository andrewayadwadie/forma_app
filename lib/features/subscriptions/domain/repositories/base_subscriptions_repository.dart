import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../data/models/subscription-model/subscription_model.dart';
import '../usecase/subscripe_to_package_usecase.dart';

abstract class BaseSubscriptionsRepository {
  Future<Either<Failure, SubscriptionModel>> subscripeToPackage(
      SubscripeToPackageParams params);
  Future<Either<Failure, List<SubscriptionModel>>> getUserSubscriptionslist(
      NoParams params);
}
