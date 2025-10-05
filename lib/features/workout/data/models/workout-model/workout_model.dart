// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

import '../day-model/day_model.dart';

part 'workout_model.freezed.dart';
part 'workout_model.g.dart';

@freezed
class WorkoutModel with _$WorkoutModel {
  const WorkoutModel._();
  const factory WorkoutModel({@Default([]) List<WeekModel> weeks}) =
      _WorkoutModel;
  factory WorkoutModel.fromJson(Map<String, dynamic> json) =>
      _$WorkoutModelFromJson(json);
}

@freezed
class WeekModel with _$WeekModel {
  const WeekModel._();

  const factory WeekModel({
    @JsonKey(name: "_id") String? id,
    int? number,
    @Default([]) List<DayModel> days,
  }) = _WeekModel;
  factory WeekModel.fromJson(Map<String, dynamic> json) =>
      _$WeekModelFromJson(json);
}
