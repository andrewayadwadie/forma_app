part of 'compare_progress_bloc.dart';

@freezed
class CompareProgressState with _$CompareProgressState {
  const factory CompareProgressState({
    @Default(RequestState.init) RequestState requestState,
    File? beforeImage,
    File? afterImage,
    String? errorMsg,
  }) = _CompareProgressState;
}
