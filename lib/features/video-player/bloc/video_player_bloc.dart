import 'package:bloc/bloc.dart';
import '../../../core/enums/request_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:video_player/video_player.dart';

import '../widgets/video_contoller_bar.dart';

part 'video_player_bloc.freezed.dart';
part 'video_player_event.dart';
part 'video_player_state.dart';

@injectable
class VideoPlayerBloc extends Bloc<VideoPlayerEvent, VideoPlayerState> {
  VideoPlayerController? controller;

  VideoPlayerBloc() : super(VideoPlayerState()) {
    on<_Started>(_onStarted);
    on<_Play>(_onPlay);
    on<_Pause>(_onPause);
    on<_Seek>(_onSeek);
    on<_UpdatePosition>(_onUpdatePosition);
    on<_ToggleFullScreen>(_onToggleFullScreen);
    on<_ToggleMute>(_onToggleMute);
  }

  Future<void> _onStarted(
      _Started event, Emitter<VideoPlayerState> emit) async {
    emit(state.copyWith(
        url: event.videoUrl,
        isFullScreen: event.isFullScreen,
        barBuilder: event.barBuilder,
        requestState: RequestState.loading));
    try {
      controller = VideoPlayerController.networkUrl(Uri.parse(
          "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4"));
      // controller = VideoPlayerController.networkUrl(Uri.parse(event.videoUrl));
      await controller!.initialize();
      controller!.setLooping(true);
      // Add listener to update position
      controller!.addListener(() {
        if (controller != null && controller!.value.isInitialized) {
          add(VideoPlayerEvent.updatePosition(controller!.value.position));
        }
      });

      emit(state.copyWith(
        requestState: RequestState.loaded,
        duration: controller!.value.duration,
      ));
      add(const VideoPlayerEvent.play());
    } catch (e) {
      emit(state.copyWith(
        requestState: RequestState.error,
        errorMsg: e.toString(),
      ));
    }
  }

  Future<void> _onPlay(_Play event, Emitter<VideoPlayerState> emit) async {
    if (controller != null && !controller!.value.isPlaying) {
      await controller!.play();
      emit(state.copyWith(
          position: controller!.value.position, isPlaying: true));
    }
  }

  Future<void> _onPause(_Pause event, Emitter<VideoPlayerState> emit) async {
    if (controller != null && controller!.value.isPlaying) {
      await controller!.pause();
      emit(state.copyWith(
          position: controller!.value.position, isPlaying: false));
    }
  }

  Future<void> _onSeek(_Seek event, Emitter<VideoPlayerState> emit) async {
    if (controller != null) {
      await controller!.seekTo(event.duration);
      emit(state.copyWith(position: event.duration));
    }
  }

  void _onUpdatePosition(
      _UpdatePosition event, Emitter<VideoPlayerState> emit) {
    emit(state.copyWith(
        position: event.position, isPlaying: controller!.value.isPlaying));
  }

  void _onToggleFullScreen(
      _ToggleFullScreen event, Emitter<VideoPlayerState> emit) {
    emit(state.copyWith(isFullScreen: !state.isFullScreen));
  }

  void _onToggleMute(_ToggleMute event, Emitter<VideoPlayerState> emit) {
    if (controller != null) {
      controller!.setVolume(state.isMute ? 1 : 0);
    }
    emit(state.copyWith(isMute: !state.isMute));
  }

  @override
  Future<void> close() {
    controller?.dispose();
    return super.close();
  }
}
