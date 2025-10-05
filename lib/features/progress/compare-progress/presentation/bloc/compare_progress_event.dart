part of 'compare_progress_bloc.dart';

@freezed
class CompareProgressEvent with _$CompareProgressEvent {
  const factory CompareProgressEvent.started() = _Started;
  const factory CompareProgressEvent.selectImage(int index, File file) =
      _SelectImage;
  const factory CompareProgressEvent.saveToProgress() = _SaveToProgress;
}
