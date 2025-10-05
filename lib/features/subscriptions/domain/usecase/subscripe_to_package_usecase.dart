import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../data/models/subscription-model/subscription_model.dart';
import '../repositories/base_subscriptions_repository.dart';

@injectable
class SubscripeToPackageUsecase
    extends BaseUseCase<SubscriptionModel, SubscripeToPackageParams> {
  final BaseSubscriptionsRepository repository;
  SubscripeToPackageUsecase({required this.repository});
  @override
  Future<Either<Failure, SubscriptionModel>> call(
      SubscripeToPackageParams params) async {
    return repository.subscripeToPackage(params);
  }
}

class SubscripeToPackageParams {
  final String type;
  final String packageId;
  final String userId;
  SubscripeToPackageParams(
      {required this.type, required this.packageId, required this.userId});
}
