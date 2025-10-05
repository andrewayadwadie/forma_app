import 'package:bloc/bloc.dart';
import '../../../../../core/enums/request_state.dart';
import '../../../../../core/usecase/base_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../forma/data/models/program-model/program_model.dart';
import '../../../domain/usecase/get_package_details_usecase.dart';

part 'unsubscribe_program_bloc.freezed.dart';
part 'unsubscribe_program_event.dart';
part 'unsubscribe_program_state.dart';

@injectable
class UnsubscribeProgramBloc
    extends Bloc<UnsubscribeProgramEvent, UnsubscribeProgramState> {
  final GetPackageDetailsUsecase _getPackageDetails;
  UnsubscribeProgramBloc(this._getPackageDetails)
      : super(UnsubscribeProgramState()) {
    on<_Started>((event, emit) async {
      emit(state.copyWith(
          errorMsg: null,
          requestState: RequestState.loading,
          programDetails: null,
          gymVideo: event.isGymVideo));
      final result = await _getPackageDetails(BaseShowItemParam(event.id));
      result.fold((l) {
        emit(state.copyWith(
            errorMsg: l.message, requestState: RequestState.error));
      }, (r) {
        emit(state.copyWith(
            errorMsg: null,
            requestState: RequestState.loaded,
            programDetails: r));
      });
    });
  }
}
