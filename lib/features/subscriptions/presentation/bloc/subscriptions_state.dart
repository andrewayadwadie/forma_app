part of 'subscriptions_bloc.dart';

@freezed
class SubscriptionsState with _$SubscriptionsState {
  const factory SubscriptionsState({
    @Default(RequestState.init) RequestState requestState,
    @Default([]) List<SubscriptionModel> subscriptions,
    String? errorMsg,
  }) = _SubscriptionsState;
}
