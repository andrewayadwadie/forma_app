import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'story_status_event.dart';
part 'story_status_state.dart';
part 'story_status_bloc.freezed.dart';

@injectable
class StoryStatusBloc extends Bloc<StoryStatusEvent, StoryStatusState> {
  StoryStatusBloc() : super(const StoryStatusState()) {
    on<_ChangeStoryStatus>(_onChangeStoryStatus);
    on<_StartTimer>(_onStartTimer);
    on<_StopTimer>(_onStopTimer);
  }

  Timer? _timer;

  Future<void> _onChangeStoryStatus(
      _ChangeStoryStatus event, Emitter<StoryStatusState> emit) async {
    emit(state.copyWith(isPaused: event.isPaused));
  }

  Future<void> _onStartTimer(
      _StartTimer event, Emitter<StoryStatusState> emit) async {
    _timer?.cancel(); // Cancel any existing timer
    emit(state.copyWith(elapsedTime: 0)); // Reset elapsed time to 0

    // Use a Stream to emit elapsed time updates
    await emit.forEach<int>(
      Stream.periodic(const Duration(seconds: 1), (count) => count + 1),
      onData: (elapsedTime) => state.copyWith(elapsedTime: elapsedTime),
      onError: (_, __) => state, // Handle errors gracefully
    );
  }

  Future<void> _onStopTimer(
      _StopTimer event, Emitter<StoryStatusState> emit) async {
    _timer?.cancel(); // Cancel any existing timer
    emit(state.copyWith(
        elapsedTime: state.elapsedTime)); // Keep the current elapsed time
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
