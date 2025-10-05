part of 'profile_bloc.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.started() = _Started;
  const factory ProfileEvent.updateField(ProfileFields field, value) =
      _UpdateField;
  const factory ProfileEvent.resetUpdateState() = _ResetUpdateState;
  const factory ProfileEvent.updateUserProfile() = _UpdateUserProfile;
  const factory ProfileEvent.logout() = _Logout;
}
