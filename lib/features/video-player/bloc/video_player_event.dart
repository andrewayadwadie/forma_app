part of 'video_player_bloc.dart';

@freezed
class VideoPlayerEvent with _$VideoPlayerEvent {
  const factory VideoPlayerEvent.started(String videoUrl, bool isFullScreen,
      {VideoContollerBarBuilder? barBuilder}) = _Started;
  const factory VideoPlayerEvent.play() = _Play;
  const factory VideoPlayerEvent.pause() = _Pause;
  const factory VideoPlayerEvent.seek(Duration duration) = _Seek;
  const factory VideoPlayerEvent.updatePosition(Duration position) =
      _UpdatePosition;
  const factory VideoPlayerEvent.toggleMute() = _ToggleMute;
  const factory VideoPlayerEvent.toggleFullScreen() = _ToggleFullScreen;
}
