part of 'terms_bloc.dart';

@freezed
class TermsState with _$TermsState {
  const factory TermsState({
    @Default(RequestState.init) RequestState requestState,
    TermsModel? terms,
    String? errorMsg,
  }) = _TermsState;
}
