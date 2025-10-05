part of 'login_bloc.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState({
    @Default(RequestState.init) RequestState requestState,
    @Default(59) int seconds,
    String? verifyId,
    String? phoneNumber,
    String? verificationCode,
    String? errorMsg,
    UserModel? user,
  }) = _LoginState;
}
