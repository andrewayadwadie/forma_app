part of 'education_details_bloc.dart';

@freezed
class EducationDetailsState with _$EducationDetailsState {
  const factory EducationDetailsState({
    @Default(RequestState.init) RequestState requestState,
    @Default([]) List<ModuleModel> modules,
    String? errorMsg,
  }) = _Initial;
}
