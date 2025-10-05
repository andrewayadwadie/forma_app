import 'package:dartz/dartz.dart';
import '../../../auth/data/models/user-model/user_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../repositories/base_profile_repository.dart';

@injectable
class GetUserProfileUsecase extends BaseUseCase<UserModel, NoParams> {
  final BaseProfileRepository repository;
  GetUserProfileUsecase({required this.repository});
  @override
  Future<Either<Failure, UserModel>> call(NoParams params) async {
    return repository.getUserProfile(params);
  }
}
