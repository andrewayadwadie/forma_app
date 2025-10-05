part of 'subscriptions_bloc.dart';

@freezed
class SubscriptionsEvent with _$SubscriptionsEvent {
  const factory SubscriptionsEvent.started() = _Started;
  const factory SubscriptionsEvent.subscribeToPackage(String id) =
      _SubscribeToPackage;
}
