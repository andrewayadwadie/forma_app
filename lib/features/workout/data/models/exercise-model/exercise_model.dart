// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'exercise_model.freezed.dart';
part 'exercise_model.g.dart';

@HiveType(typeId: 6)
@freezed
class ExerciseModel with _$ExerciseModel {
  const ExerciseModel._();

  const factory ExerciseModel({
    @HiveField(0) @JsonKey(name: "_id") String? id,
    @HiveField(1) String? name,
    @HiveField(2) String? description,
    @HiveField(3) String? video,
    @HiveField(4) @Default([]) List<int> sets,
    @HiveField(5) int? restInSeconds,
    @HiveField(6) @Default("created_at") String? createdAt,
    @HiveField(7) @Default("updated_at") String? updatedAt,
    @HiveField(8) String? image,
    @HiveField(9) @Default([]) List<String> instructions,
  }) = _ExerciseModel;
  factory ExerciseModel.fromJson(Map<String, dynamic> json) =>
      _$ExerciseModelFromJson(json);
}
