part of 'register_bloc.dart';

@freezed
class RegisterState with _$RegisterState {
  const factory RegisterState({
    @Default(RequestState.init) RequestState requestState,
    @Default(1) int activeStep,
    String? phoneNumber,
    String? fullName,
    String? email,
    String? password,
    String? confirmPassword,
    String? referralCode,
    String? errorMsg,
    @Default(true) bool receivemarketingMessages,
    @Default(false) bool isPasswordVisible,
    @Default(false) bool isConfirmPasswordVisible,
    UserModel? user,
  }) = _RegisterState;
}
