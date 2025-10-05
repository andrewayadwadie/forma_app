import 'package:bloc/bloc.dart';
import '../../../../core/enums/request_state.dart';
import '../../../../core/usecase/base_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../workout/data/models/day-model/day_model.dart';
import '../../domain/usecase/get_dowload_items_usecase.dart';
import '../../domain/usecase/get_saved_items_usecase.dart';

part 'saved_and_dowloads_bloc.freezed.dart';
part 'saved_and_dowloads_event.dart';
part 'saved_and_dowloads_state.dart';

@injectable
class SavedAndDowloadsBloc
    extends Bloc<SavedAndDowloadsEvent, SavedAndDowloadsState> {
  final GetSavedItemsListUsecase getSavedItemsList;
  final GetDownloadItemsListUsecase getDownloadItemsList;
  SavedAndDowloadsBloc({
    required this.getDownloadItemsList,
    required this.getSavedItemsList,
  }) : super(SavedAndDowloadsState()) {
    on<_Started>((event, emit) {});
    on<_GetDownloadItems>((event, emit) async {
      emit(state.copyWith(requestState: RequestState.loading, errorMsg: null));
      final response = await getDownloadItemsList(NoParams());
      response.fold((l) {
        emit(state.copyWith(
          requestState: RequestState.error,
          errorMsg: l.message,
        ));
      }, (r) {
        emit(state.copyWith(
            requestState: RequestState.loaded,
            dowloadItems: r,
            errorMsg: null));
      });
    });
    on<_GetSavedItems>((event, emit) async {
      emit(state.copyWith(requestState: RequestState.loading, errorMsg: null));
      final response = await getSavedItemsList(NoParams());
      response.fold((l) {
        emit(state.copyWith(
          requestState: RequestState.error,
          errorMsg: l.message,
        ));
      }, (r) {
        emit(state.copyWith(
            requestState: RequestState.loaded, savedItems: r, errorMsg: null));
      });
    });
  }
}
