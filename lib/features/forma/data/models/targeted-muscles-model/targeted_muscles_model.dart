// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'targeted_muscles_model.freezed.dart';
part 'targeted_muscles_model.g.dart';

@freezed
class TargetedMuscleModel with _$TargetedMuscleModel {
  const TargetedMuscleModel._();

  const factory TargetedMuscleModel({
    String? muscle,
    double? percentage,
  }) = _TargetedMuscleModel;
  factory TargetedMuscleModel.fromJson(Map<String, dynamic> json) =>
      _$TargetedMuscleModelFromJson(json);
}
