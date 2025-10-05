part of 'preview_program_bloc.dart';

@freezed
class PreviewProgramEvent with _$PreviewProgramEvent {
  const factory PreviewProgramEvent.started(String id, bool isGymVideo) =
      _Started;
  const factory PreviewProgramEvent.toggleIndex(int newIndex) = _ToggleIndex;
  const factory PreviewProgramEvent.toggleWeekIndex(int newIndex) =
      _ToggleWeekIndex;
}
