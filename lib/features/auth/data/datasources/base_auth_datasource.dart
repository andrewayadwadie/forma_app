import '../../domain/usecase/login_usecase.dart';
import '../../domain/usecase/register_usecase.dart';
import '../../domain/usecase/send_otp_usecase.dart';

abstract class BaseAuthDataSource {
  Future sendOtp(SendOtpParams params);
  Future register(RegisterParams params);
  Future login(LoginParams params);
}
