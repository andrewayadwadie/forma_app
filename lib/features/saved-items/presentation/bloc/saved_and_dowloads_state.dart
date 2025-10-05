part of 'saved_and_dowloads_bloc.dart';

@freezed
class SavedAndDowloadsState with _$SavedAndDowloadsState {
  const factory SavedAndDowloadsState({
    @Default(RequestState.init) RequestState requestState,
    @Default([]) List<DayModel> savedItems,
    @Default([]) List<DayModel> dowloadItems,
    String? errorMsg,
  }) = _SavedAndDowloadsState;
}
