part of 'login_bloc.dart';

@freezed
class LoginEvent with _$LoginEvent {
  const factory LoginEvent.started() = _Started;
  const factory LoginEvent.updateFields(
      VerificationFields verificationField, String value) = _UpdateFields;
  const factory LoginEvent.resetTimer() = _ResetTimer;
  const factory LoginEvent.resetState() = _ResetState;
  const factory LoginEvent.resendCode() = _ResendCode;
  const factory LoginEvent.updateTimeCounter() = _UpdateTimeCounter;
  const factory LoginEvent.login() = _Login;
}
