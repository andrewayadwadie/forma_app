import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/enums/request_state.dart';

part 'add_photo_progress_bloc.freezed.dart';
part 'add_photo_progress_event.dart';
part 'add_photo_progress_state.dart';

@injectable
class AddPhotoProgressBloc
    extends Bloc<AddPhotoProgressEvent, AddPhotoProgressState> {
  AddPhotoProgressBloc() : super(AddPhotoProgressState()) {
    on<_Started>((event, emit) {
      emit(state.copyWith(date: DateTime.now()));
    });
    on<_SelectDate>((event, emit) {
      emit(state.copyWith(date: event.date));
    });
    on<_SelectImage>((event, emit) {
      Map<String, File?> images = Map.of(state.images);
      String key = images.keys.toList()[state.activeImageIndex];
      images[key] = event.image;
      emit(state.copyWith(images: images));
    });
    on<_AddWeight>((event, emit) {
      // TODO: implement event handler
    });
    on<_SaveToProgress>((event, emit) {
      // TODO: implement event handler
    });
    on<_SelectImageIndex>((event, emit) {
      emit(state.copyWith(activeImageIndex: event.index));
    });
  }
}
