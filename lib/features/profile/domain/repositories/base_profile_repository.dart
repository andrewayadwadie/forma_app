import 'package:dartz/dartz.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../../auth/data/models/user-model/user_model.dart';

import '../../../../core/errors/failure.dart';
import '../usecase/update_user_profile_usecase.dart';

abstract class BaseProfileRepository {
  Future<Either<Failure, UserModel>> getUserProfile(NoParams params);
  Future<Either<Failure, UserModel>> updateUserProfile(
      UpdateProfileParams params);
  Future<Either<Failure, void>> logout(NoParams params);
}
