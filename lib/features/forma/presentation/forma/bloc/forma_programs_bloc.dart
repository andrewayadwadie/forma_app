import 'package:bloc/bloc.dart';
import '../../../../../core/enums/request_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/usecase/base_usecase.dart';
import '../../../data/models/program-model/program_model.dart';
import '../../../domain/usecase/get_forma_programs_usecase.dart';

part 'forma_programs_bloc.freezed.dart';
part 'forma_programs_event.dart';
part 'forma_programs_state.dart';

@injectable
class FormaProgramsBloc extends Bloc<FormaProgramsEvent, FormaProgramsState> {
  final GetFormaProgramsUsecase getFormaPrograms;
  FormaProgramsBloc(this.getFormaPrograms) : super(FormaProgramsState()) {
    on<_Started>((event, emit) async {
      emit(state.copyWith(requestState: RequestState.loading));
      final response = await getFormaPrograms(NoParams());
      response.fold((l) {
        emit(state.copyWith(
            requestState: RequestState.error, errorMsg: l.message));
      }, (r) {
        emit(state.copyWith(requestState: RequestState.loaded, programs: r));
      });
    });
  }
}
