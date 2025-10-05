import 'dart:io';

import 'package:bloc/bloc.dart';
import '../../../../../core/di/injection.dart';
import '../../../../../core/network/token_handler.dart';
import '../../../../../core/storage/secure_storage.dart';
import '../../../../../core/storage/storage_keys.dart';
import '../../../../../core/usecase/base_usecase.dart';
import '../../../../auth/data/models/user-model/user_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/enums/request_state.dart';
import '../../../domain/usecase/get_user_profile_usecase.dart';
import '../../../domain/usecase/logout_usecase.dart';
import '../../../domain/usecase/update_user_profile_usecase.dart';
import '../enums/profile_fields.dart';

part 'profile_bloc.freezed.dart';
part 'profile_event.dart';
part 'profile_state.dart';

@injectable
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetUserProfileUsecase getUserProfile;
  final LogoutUsecase logout;
  final UpdateUserProfileUsecase updateUserProfile;
  ProfileBloc(
      {required this.getUserProfile,
      required this.updateUserProfile,
      required this.logout})
      : super(ProfileState()) {
    on<_Started>((event, emit) async {
      if (await TokenHandler.getUserToken() == null ||
          await getIt.get<SecureStorage>().getValue(StorageKeys.userId) ==
              null) {
        return;
      }
      emit(state.copyWith(requestState: RequestState.loading));
      final result = await getUserProfile(NoParams());
      result.fold(
          (l) => emit(state.copyWith(
              requestState: RequestState.error, errorMsg: l.message)),
          (r) => emit(state.copyWith(
                requestState: RequestState.loaded,
                user: r,
                updatedFullName: r.name,
                updatedPhone: r.phone,
                updatedEmail: r.email,
                updatedBirthDate: r.birthDate,
              )));
    });

    on<_Logout>((event, emit) async {
      emit(state.copyWith(requestState: RequestState.loading));
      await logout(NoParams());
      emit(state.copyWith(requestState: RequestState.loaded, user: null));
    });
    on<_UpdateField>((event, emit) {
      switch (event.field) {
        case ProfileFields.image:
          emit(state.copyWith(updtedImage: event.value));
        case ProfileFields.fullName:
          emit(state.copyWith(updatedFullName: event.value));
        case ProfileFields.phone:
          emit(state.copyWith(updatedPhone: event.value));
        case ProfileFields.email:
          emit(state.copyWith(updatedEmail: event.value));
        case ProfileFields.birthDate:
          emit(state.copyWith(updatedBirthDate: event.value));
      }
    });
    on<_ResetUpdateState>((event, emit) {
      emit(state.copyWith(
        requestState: RequestState.loaded,
        updtedImage: null,
        updatedBirthDate: null,
        updatedEmail: null,
        updatedFullName: null,
        updatedPhone: null,
        errorMsg: null,
      ));
    });
    on<_UpdateUserProfile>((event, emit) async {
      emit(state.copyWith(requestState: RequestState.loading));
      final result = await updateUserProfile(UpdateProfileParams(
        name: state.updatedFullName,
        email: state.updatedEmail,
        phone: state.updatedPhone,
        birthDate: state.updatedBirthDate,
        image: state.updtedImage,
      ));
      result.fold(
          (l) => emit(state.copyWith(
              requestState: RequestState.error, errorMsg: l.message)), (r) {
        emit(state.copyWith(
          requestState: RequestState.loaded,
          user: r,
          updatedFullName: r.name,
          updatedPhone: r.phone,
          updatedEmail: r.email,
          updatedBirthDate: r.birthDate,
        ));
        add(ProfileEvent.resetUpdateState());
      });
    });
  }
}
