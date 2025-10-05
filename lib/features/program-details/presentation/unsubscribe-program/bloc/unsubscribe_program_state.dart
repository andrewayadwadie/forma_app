part of 'unsubscribe_program_bloc.dart';

@freezed
class UnsubscribeProgramState with _$UnsubscribeProgramState {
  const factory UnsubscribeProgramState({
    @Default(RequestState.init) RequestState requestState,
    ProgramModel? programDetails,
    @Default(true) bool gymVideo,
    String? errorMsg,
  }) = _UnsubscribeProgramState;
}
