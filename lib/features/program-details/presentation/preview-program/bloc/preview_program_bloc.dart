import 'package:bloc/bloc.dart';
import '../../../../../core/enums/request_state.dart';
import '../../../../forma/data/models/program-model/program_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/usecase/base_usecase.dart';
import '../../../domain/usecase/get_package_details_usecase.dart';

part 'preview_program_bloc.freezed.dart';
part 'preview_program_event.dart';
part 'preview_program_state.dart';

@injectable
class PreviewProgramBloc
    extends Bloc<PreviewProgramEvent, PreviewProgramState> {
  final GetPackageDetailsUsecase _getPackageDetails;
  PreviewProgramBloc(this._getPackageDetails) : super(PreviewProgramState()) {
    on<_Started>((event, emit) async {
      emit(state.copyWith(
          errorMsg: null,
          requestState: RequestState.loading,
          program: null,
          gymVideo: event.isGymVideo));
      final result = await _getPackageDetails(BaseShowItemParam(event.id));
      result.fold((l) {
        emit(state.copyWith(
            errorMsg: l.message, requestState: RequestState.error));
      }, (r) {
        emit(state.copyWith(
            errorMsg: null, requestState: RequestState.loaded, program: r));
      });
    });
    on<_ToggleIndex>((event, emit) {
      emit(state.copyWith(activeIndex: event.newIndex));
    });
    on<_ToggleWeekIndex>((event, emit) {
      emit(state.copyWith(selectedWeekIndex: event.newIndex));
    });
  }
}
