import 'package:bloc/bloc.dart';
import '../../../../core/enums/request_state.dart';
import '../../data/models/terms_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/usecase/base_usecase.dart';
import '../../domain/usecase/get_terms_usecase.dart.dart';

part 'terms_bloc.freezed.dart';
part 'terms_event.dart';
part 'terms_state.dart';

@injectable
class TermsBloc extends Bloc<TermsEvent, TermsState> {
  final GetTermsUsecase getTerms;
  TermsBloc(this.getTerms) : super(TermsState()) {
    on<TermsEvent>((event, emit) async {
      emit(state.copyWith(requestState: RequestState.loading));

      final response = await getTerms(NoParams());
      response.fold((l) {
        emit(state.copyWith(
            requestState: RequestState.error, errorMsg: l.message));
      }, (r) {
        emit(state.copyWith(requestState: RequestState.loaded, terms: r));
      });
    });
  }
}
