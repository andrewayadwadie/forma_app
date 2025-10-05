import 'dart:io';

import 'package:bloc/bloc.dart';
import '../../../../../core/enums/request_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'compare_progress_bloc.freezed.dart';
part 'compare_progress_event.dart';
part 'compare_progress_state.dart';

@injectable
class CompareProgressBloc
    extends Bloc<CompareProgressEvent, CompareProgressState> {
  CompareProgressBloc() : super(CompareProgressState()) {
    on<_Started>((event, emit) {});
    on<_SelectImage>((event, emit) {
      switch (event.index) {
        case 0:
          emit(state.copyWith(beforeImage: event.file));
          break;
        case 1:
          emit(state.copyWith(afterImage: event.file));
          break;
      }
    });
  }
}
