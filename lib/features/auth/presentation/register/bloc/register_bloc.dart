import 'package:bloc/bloc.dart';
import '../../../../../core/helpers/app_validatior.dart';
import '../../../data/models/user-model/user_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/enums/request_state.dart';
import '../../../../../generated/translations.g.dart';
import '../../../domain/usecase/register_usecase.dart';
import '../enums/register_feilds.dart';

part 'register_bloc.freezed.dart';
part 'register_event.dart';
part 'register_state.dart';

@injectable
class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final RegisterUsecase register;

  RegisterBloc(this.register) : super(RegisterState()) {
    on<_Started>((event, emit) {});
    on<_UpdateFields>((event, emit) {
      switch (event.registerFields) {
        case RegisterFields.fullName:
          emit(state.copyWith(fullName: event.value));
        case RegisterFields.email:
          emit(state.copyWith(email: event.value));
        case RegisterFields.password:
          emit(state.copyWith(password: event.value));
        case RegisterFields.confirmPassword:
          emit(state.copyWith(confirmPassword: event.value));
        case RegisterFields.referralCode:
          emit(state.copyWith(referralCode: event.value));
        case RegisterFields.activeStep:
          emit(state.copyWith(activeStep: int.tryParse(event.value) ?? 0));
        case RegisterFields.phoneNumber:
          emit(state.copyWith(phoneNumber: event.value));
      }
    });
    on<_ToggleVisiblePassword>((event, emit) {
      emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
    });
    on<_ToggleConfirmVisiblePassword>((event, emit) {
      emit(state.copyWith(
          isConfirmPasswordVisible: !state.isConfirmPasswordVisible));
    });
    on<_ToggleReceivemarketingMessages>((event, emit) {
      emit(state.copyWith(
          receivemarketingMessages: !state.receivemarketingMessages));
    });
    on<_ResetErrorState>((event, emit) {
      emit(state.copyWith(requestState: RequestState.init, errorMsg: null));
    });
    on<_Register>((event, emit) async {
      emit(state.copyWith(requestState: RequestState.loading));
      final result = await register(
        RegisterParams(
            name: state.fullName!,
            email: state.email!,
            password: state.password!,
            referralCode: state.referralCode,
            phone: state.phoneNumber!,
            receiveMarketingMessages: state.receivemarketingMessages),
      );
      result.fold((l) {
        emit(state.copyWith(
            requestState: RequestState.error, errorMsg: l.message));
      }, (r) {
        emit(state.copyWith(requestState: RequestState.loaded, user: r));
      });
    });
  }

  Future<String?> vaildate() async {
    if (state.fullName == null || state.fullName!.isEmpty) {
      return LocaleKeys.please_enter_full_name;
    }
    String? phoneError =
        await AppValidatior.isVaildPhoneNumber(state.phoneNumber);
    if (phoneError != null) {
      return phoneError;
    }
    String? errorEmail = AppValidatior.isVaildEmail(state.email);
    if (errorEmail != null) {
      return errorEmail;
    }
    if (state.email == null || state.email!.isEmpty) {
      return LocaleKeys.please_enter_email;
    }
    if (state.password == null || state.password!.isEmpty) {
      return LocaleKeys.please_enter_password;
    }
    if (state.confirmPassword == null || state.confirmPassword!.isEmpty) {
      return LocaleKeys.please_enter_confirm_password;
    }
    if (state.confirmPassword != state.password) {
      return LocaleKeys.passwords_do_not_match;
    }
    return null;
  }
}
