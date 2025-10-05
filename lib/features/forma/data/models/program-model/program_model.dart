// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

import '../../../../workout/data/models/workout-model/workout_model.dart';
import '../targeted-muscles-model/targeted_muscles_model.dart';

part 'program_model.freezed.dart';
part 'program_model.g.dart';

@freezed
class ProgramModel with _$ProgramModel {
  const ProgramModel._();

  const factory ProgramModel({
    @HiveField(0) @JsonKey(name: "_id") String? id,
    @HiveField(1) String? image,
    @HiveField(2) String? gymVideo,
    @HiveField(3) String? homeVideo,
    @HiveField(4) String? description,
    @HiveField(5) String? activeParts,
    @HiveField(6) String? faqs,
    String? duration,
    int? daysPerWeek,
    @HiveField(7) double? price,
    @HiveField(8) String? name,
    @HiveField(9) int? numberOfWeeks,
    @HiveField(10) @Default([]) List<TargetedMuscleModel> targetedMuscles,
    WorkoutModel? workout,
  }) = _ProgramModel;
  factory ProgramModel.fromJson(Map<String, dynamic> json) =>
      _$ProgramModelFromJson(json);
}
