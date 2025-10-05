part of 'story_status_bloc.dart';

@freezed
class StoryStatusState with _$StoryStatusState {
  const factory StoryStatusState({
    @Default(false) bool isPaused,
    @Default(0) int elapsedTime, // Elapsed time in seconds
  }) = _StoryStatusState;
}
