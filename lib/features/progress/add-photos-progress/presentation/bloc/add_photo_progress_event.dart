part of 'add_photo_progress_bloc.dart';

@freezed
class AddPhotoProgressEvent with _$AddPhotoProgressEvent {
  const factory AddPhotoProgressEvent.started() = _Started;
  const factory AddPhotoProgressEvent.selectDate(DateTime date) = _SelectDate;
  const factory AddPhotoProgressEvent.selectImage(File image) = _SelectImage;
  const factory AddPhotoProgressEvent.addWeight(String weight) = _AddWeight;
  const factory AddPhotoProgressEvent.selectImageIndex(int index) =
      _SelectImageIndex;
  const factory AddPhotoProgressEvent.saveToProgress() = _SaveToProgress;
}
