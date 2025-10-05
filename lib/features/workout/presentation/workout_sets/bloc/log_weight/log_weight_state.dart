part of 'log_weight_bloc.dart';

@freezed
class LogWeightState with _$LogWeightState {
  const factory LogWeightState({
    @Default([]) List<int> weights,
    @Default([]) List<WrokoutSetState> states,
    @Default([]) List<List<WrokoutSetState>> circuitStates,
    @Default([]) List<Map<String, dynamic>> sets,
    @Default(false) bool isButtonActive,
    @Default(false) bool isSubmitted,
    @Default(RequestState.init) RequestState requestState,
    String? errorMsg,
    ProgressResponseModel? progressResponse,
  }) = _LogWeightState;
}
