part of 'profile_bloc.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(RequestState.init) RequestState requestState,
    UserModel? user,
    String? updatedFullName,
    String? updatedPhone,
    String? updatedEmail,
    String? updatedBirthDate,
    File? updtedImage,
    String? errorMsg,
  }) = _ProfileState;
}
