// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import 'workout_set_model.dart';
part 'workout_completed_model.freezed.dart';
part 'workout_completed_model.g.dart';

@freezed
class WorkoutsCompletedModel with _$WorkoutsCompletedModel {
  const factory WorkoutsCompletedModel({
    required int weekNumber,
    required int dayNumber,
    required int circuitIndex,
    required int workoutIndex,
    required bool isCompleted,
    required List<WorkoutSetModel> sets,
    @JsonKey(name: "_id") required String id,
  }) = _WorkoutsCompletedModel;

  factory WorkoutsCompletedModel.fromJson(Map<String, dynamic> json) =>
      _$WorkoutsCompletedModelFromJson(json);
}
