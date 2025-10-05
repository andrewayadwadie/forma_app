part of 'forma_programs_bloc.dart';

@freezed
class FormaProgramsState with _$FormaProgramsState {
  const factory FormaProgramsState({
    @Default(RequestState.init) RequestState requestState,
    @Default([]) List<ProgramModel> programs,
    String? errorMsg,
  }) = _FormaProgramsState;
}
