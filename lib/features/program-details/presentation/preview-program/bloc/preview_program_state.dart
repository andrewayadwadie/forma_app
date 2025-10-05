part of 'preview_program_bloc.dart';

@freezed
class PreviewProgramState with _$PreviewProgramState {
  const factory PreviewProgramState({
    @Default(RequestState.init) RequestState requestState,
    ProgramModel? program,
    @Default(0) int activeIndex,
    String? errorMsg,
    @Default(["Week 1", "Week 2", "Week 3", "week 4"]) List<String> weeks,
    @Default(0) int selectedWeekIndex,
    @Default(false) bool gymVideo,
  }) = _PreviewProgramState;
}
