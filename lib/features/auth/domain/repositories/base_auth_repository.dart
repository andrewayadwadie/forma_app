import 'package:dartz/dartz.dart';
import '../usecase/send_otp_usecase.dart';

import '../../../../core/errors/failure.dart';
import '../../data/models/user-model/user_model.dart';
import '../usecase/login_usecase.dart';
import '../usecase/register_usecase.dart';

abstract class BaseAuthRepository {
  Future<Either<Failure, String>> sendOtpCode(SendOtpParams params);
  Future<Either<Failure, UserModel>> register(RegisterParams params);
  Future<Either<Failure, UserModel>> login(LoginParams params);
}
