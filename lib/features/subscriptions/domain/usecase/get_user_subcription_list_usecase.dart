import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../data/models/subscription-model/subscription_model.dart';
import '../repositories/base_subscriptions_repository.dart';

@injectable
class GetUserSubcriptionListUsecase
    extends BaseUseCase<List<SubscriptionModel>, NoParams> {
  final BaseSubscriptionsRepository repository;
  GetUserSubcriptionListUsecase({required this.repository});
  @override
  Future<Either<Failure, List<SubscriptionModel>>> call(NoParams params) async {
    return repository.getUserSubscriptionslist(params);
  }
}
