part of 'add_photo_progress_bloc.dart';

@freezed
class AddPhotoProgressState with _$AddPhotoProgressState {
  const factory AddPhotoProgressState({
    @Default(RequestState.init) RequestState requestState,
    @Default({"front": null, "side": null, "back": null})
    Map<String, File?> images,
    double? weight,
    DateTime? date,
    String? errorMsg,
    @Default(0) int activeImageIndex,
  }) = _AddPhotoProgressState;
}
