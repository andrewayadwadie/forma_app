import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/enums/request_state.dart';
import '../../../data/models/user-model/user_model.dart';
import '../../../domain/usecase/login_usecase.dart';
import '../../../domain/usecase/send_otp_usecase.dart';
import '../enums/verification_fields.dart';

part 'login_bloc.freezed.dart';
part 'login_event.dart';
part 'login_state.dart';

@injectable
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final SendOtpCodeUseCase _sendOtpCode;
  final LoginUsecase _login;
  Timer? _timer;
  LoginBloc(this._sendOtpCode, this._login) : super(LoginState()) {
    on<_Started>((event, emit) async {
      emit(state.copyWith(requestState: RequestState.loading));
      final response =
          await _sendOtpCode(SendOtpParams(phone: state.phoneNumber!));
      response.fold((l) {
        emit(state.copyWith(
            requestState: RequestState.error, errorMsg: l.message));
      }, (r) {
        emit(state.copyWith(requestState: RequestState.loaded, verifyId: r));
        initTimer();
      });
    });
    on<_UpdateFields>((event, emit) {
      switch (event.verificationField) {
        case VerificationFields.phoneNumber:
          emit(state.copyWith(phoneNumber: event.value));
        case VerificationFields.verificationCode:
          emit(state.copyWith(verificationCode: event.value));
      }
    });
    on<_UpdateTimeCounter>((event, emit) {
      if (state.seconds > 0) {
        emit(state.copyWith(seconds: state.seconds - 1));
      } else {
        _timer?.cancel();
      }
    });
    on<_ResetTimer>(((event, emit) {
      emit(state.copyWith(seconds: 59));
      _timer?.cancel();
    }));
    on<_ResetState>((event, emit) {
      emit(state.copyWith(requestState: RequestState.init, errorMsg: null));
    });
    on<_ResendCode>((event, emit) async {
      add(LoginEvent.resetTimer());
      add(LoginEvent.started());
      initTimer();
    });

    on<_Login>((event, emit) async {
      emit(state.copyWith(requestState: RequestState.loading));
      final response = await _login(LoginParams(
        phone: state.phoneNumber!,
        verificationCode: int.tryParse(state.verificationCode!) ?? 0,
        verificationId: state.verifyId!,
      ));
      response.fold((l) {
        emit(state.copyWith(
          requestState: RequestState.error,
          errorMsg: l.message,
        ));
      }, (r) {
        emit(state.copyWith(requestState: RequestState.loaded, user: r));
      });
    });
  }

  initTimer() {
    if (_timer?.isActive == null || _timer?.isActive == false) {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        add(const LoginEvent.updateTimeCounter());
      });
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
