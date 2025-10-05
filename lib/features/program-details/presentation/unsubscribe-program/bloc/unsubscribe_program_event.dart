part of 'unsubscribe_program_bloc.dart';

@freezed
class UnsubscribeProgramEvent with _$UnsubscribeProgramEvent {
  const factory UnsubscribeProgramEvent.started(String id, bool isGymVideo) =
      _Started;
}
