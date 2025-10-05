import 'package:dartz/dartz.dart';
import '../../data/models/user-model/user_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../repositories/base_auth_repository.dart';

@injectable
class LoginUsecase extends BaseUseCase<UserModel, LoginParams> {
  final BaseAuthRepository repository;
  LoginUsecase({required this.repository});
  @override
  Future<Either<Failure, UserModel>> call(LoginParams params) async {
    return repository.login(params);
  }
}

class LoginParams {
  final String phone;
  final int verificationCode;
  final String verificationId;

  LoginParams({
    required this.phone,
    required this.verificationCode,
    required this.verificationId,
  });
}
