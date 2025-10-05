part of 'saved_and_dowloads_bloc.dart';

@freezed
class SavedAndDowloadsEvent with _$SavedAndDowloadsEvent {
  const factory SavedAndDowloadsEvent.started() = _Started;
  const factory SavedAndDowloadsEvent.getSavedItems() = _GetSavedItems;
  const factory SavedAndDowloadsEvent.getDownloadItems() = _GetDownloadItems;
}
