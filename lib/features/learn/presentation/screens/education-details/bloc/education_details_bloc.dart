import 'package:bloc/bloc.dart';
import '../../../../../../core/enums/request_state.dart';
import '../../../../data/models/module_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../domain/usecase/get_modules_list_usecase.dart';

part 'education_details_bloc.freezed.dart';
part 'education_details_event.dart';
part 'education_details_state.dart';

@injectable
class EducationDetailsBloc
    extends Bloc<EducationDetailsEvent, EducationDetailsState> {
  final GetModulesListUseCase getModulesList;
  EducationDetailsBloc(this.getModulesList) : super(EducationDetailsState()) {
    on<_Started>((event, emit) async {
      emit(state.copyWith(requestState: RequestState.loading));
      final response = await getModulesList(GetModulesListParams());
      response.fold((l) {
        emit(state.copyWith(
            requestState: RequestState.error, errorMsg: l.message));
      }, (r) {
        emit(state.copyWith(
          requestState: RequestState.loaded,
          modules: r,
        ));
      });
    });
  }
}
