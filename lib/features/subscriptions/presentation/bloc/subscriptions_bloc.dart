// ignore_for_file: depend_on_referenced_packages, unused_field

import 'dart:developer';

import 'package:bloc/bloc.dart';
import '../../../../core/enums/request_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/usecase/base_usecase.dart';
import '../../data/models/subscription-model/subscription_model.dart';
import '../../domain/usecase/get_user_subcription_list_usecase.dart';
import '../../domain/usecase/subscripe_to_package_usecase.dart';

part 'subscriptions_bloc.freezed.dart';
part 'subscriptions_event.dart';
part 'subscriptions_state.dart';

@injectable
class SubscriptionsBloc extends Bloc<SubscriptionsEvent, SubscriptionsState> {
  final GetUserSubcriptionListUsecase _getUserSubcriptionList;
  final SubscripeToPackageUsecase _subscripeToPackageUsecase;
  SubscriptionsBloc(
      this._getUserSubcriptionList, this._subscripeToPackageUsecase)
      : super(SubscriptionsState()) {
    on<_Started>((event, emit) async {
      emit(state.copyWith(
          requestState: RequestState.loading,
          errorMsg: null,
          subscriptions: []));
      final response = await _getUserSubcriptionList(NoParams());
      log("response $response");
      response.fold((l) {
        emit(state.copyWith(
            requestState: RequestState.error,
            errorMsg: l.message,
            subscriptions: []));
      }, (r) {
        emit(state.copyWith(
            requestState: RequestState.loaded,
            subscriptions: r,
            errorMsg: null));
      });
    });
  }
}
