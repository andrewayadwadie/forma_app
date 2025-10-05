part of 'video_player_bloc.dart';

@freezed
class VideoPlayerState with _$VideoPlayerState {
  const factory VideoPlayerState({
    @Default(RequestState.init) RequestState requestState,
    String? url,
    @Default(false) bool isFullScreen,
    @Default(false) bool isMute,
    @Default(true) bool isPlaying,
    Duration? position,
    Duration? duration,
    String? errorMsg,
    VideoContollerBarBuilder? barBuilder,
  }) = _VideoPlayerState;
}
