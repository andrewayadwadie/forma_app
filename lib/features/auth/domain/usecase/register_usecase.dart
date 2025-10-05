import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../data/models/user-model/user_model.dart';
import '../repositories/base_auth_repository.dart';

@injectable
class RegisterUsecase extends BaseUseCase<UserModel, RegisterParams> {
  final BaseAuthRepository repository;
  RegisterUsecase({required this.repository});
  @override
  Future<Either<Failure, UserModel>> call(RegisterParams params) async {
    return repository.register(params);
  }
}

class RegisterParams {
  final String phone;
  final String email;
  final String name;
  final String password;
  final String? referralCode;
  final bool receiveMarketingMessages;
  RegisterParams({
    required this.email,
    required this.name,
    required this.password,
    required this.phone,
    this.referralCode,
    required this.receiveMarketingMessages,
  });
}
