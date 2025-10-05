import '../../../../core/network/network_interface.dart';
import '../../domain/usecase/login_usecase.dart';
import '../../domain/usecase/register_usecase.dart';
import '../../domain/usecase/send_otp_usecase.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/api_strings.dart';
import 'base_auth_datasource.dart';

@Injectable(as: BaseAuthDataSource)
class AuthDataSourceImpl implements BaseAuthDataSource {
  final BaseNetwork _network;
  AuthDataSourceImpl(this._network);

  @override
  Future sendOtp(SendOtpParams params) async {
    return await _network
        .post(ApiStrings.sendOtp, data: {"phone": "+2${params.phone}"});
  }

  @override
  Future register(RegisterParams params) async {
    return await _network.post(ApiStrings.register, data: {
      "phone": "+2${params.phone}",
      "name": params.name,
      "email": params.email,
      "password": params.password,
      if (params.referralCode != null) "referralCode": params.referralCode,
      "receiveMarketingMessages": params.receiveMarketingMessages
    });
  }

  @override
  Future login(LoginParams params) async {
    return await _network.post(ApiStrings.login, data: {
      "phone": "+2${params.phone}",
      "verificationCode": params.verificationCode,
      "verificationId": params.verificationId,
    });
  }
}
