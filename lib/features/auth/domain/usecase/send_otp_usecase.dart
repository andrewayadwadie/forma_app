import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../repositories/base_auth_repository.dart';

@injectable
class SendOtpCodeUseCase extends BaseUseCase<String, SendOtpParams> {
  final BaseAuthRepository repository;
  SendOtpCodeUseCase({required this.repository});
  @override
  Future<Either<Failure, String>> call(SendOtpParams params) async {
    return repository.sendOtpCode(params);
  }
}

class SendOtpParams {
  final String phone;

  SendOtpParams({required this.phone});
}
