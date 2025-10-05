part of 'overview_bloc.dart';

@freezed
class OverviewState with _$OverviewState {
  const factory OverviewState({
    @Default([]) List<WrokoutSetState> states,
    @Default({}) Map<String, List<WrokoutSetState>> allStates,
    @Default({}) Map<String, List<int>> allWeights,
    @Default(false) bool isButtonActive,
    @Default([]) List<int> weights,
    @Default(false) bool isSubmitted,
    @Default(RequestState.init) RequestState requestState,
    String? errorMsg,
    ProgressResponseModel? progressResponse,
    @Default([]) List<Map<String, dynamic>> sets,
  }) = _OverviewState;
}
