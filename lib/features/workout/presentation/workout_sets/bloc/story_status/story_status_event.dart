part of 'story_status_bloc.dart';

@freezed
class StoryStatusEvent with _$StoryStatusEvent {
  const factory StoryStatusEvent.changeStoryStatus(bool isPaused) =
      _ChangeStoryStatus;
  const factory StoryStatusEvent.startTimer() = _StartTimer;
  const factory StoryStatusEvent.stopTimer() = _StopTimer;
}
