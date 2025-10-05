part of 'register_bloc.dart';

@freezed
class RegisterEvent with _$RegisterEvent {
  const factory RegisterEvent.started() = _Started;
  const factory RegisterEvent.updateFields(
      RegisterFields registerFields, String value) = _UpdateFields;
  const factory RegisterEvent.toggleReceivemarketingMessages() =
      _ToggleReceivemarketingMessages;
  const factory RegisterEvent.toggleVisiblePassword() = _ToggleVisiblePassword;
  const factory RegisterEvent.toggleConfirmVisiblePassword() =
      _ToggleConfirmVisiblePassword;
  const factory RegisterEvent.register() = _Register;
  const factory RegisterEvent.resetErrorState() = _ResetErrorState;
}
