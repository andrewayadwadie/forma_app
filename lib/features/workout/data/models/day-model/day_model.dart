// ignore_for_file: invalid_annotation_target

import '../circuit-model/circuit_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

import '../note-model/note_model.dart';

part 'day_model.freezed.dart';
part 'day_model.g.dart';

@HiveType(typeId: 0)
@freezed
class DayModel with _$DayModel {
  const DayModel._();

  const factory DayModel({
    @HiveField(0) @JsonKey(name: "_id") String? id,
    @HiveField(1) String? image,
    @HiveField(2) String? video,
    @HiveField(3) String? overview,
    @HiveField(4) int? durationInMinutes,
    @HiveField(5) int? numberOfSets,
    @HiveField(6) @Default([]) List<String> targetedMuscles,
    @HiveField(7) @Default([]) List<NoteModel> notes,
    @HiveField(8) @Default([]) List<CircuitModel> circuits,
    @HiveField(9) int? number,
    @HiveField(10) String? name,
  }) = _DayModel;
  factory DayModel.fromJson(Map<String, dynamic> json) =>
      _$DayModelFromJson(json);

  int get exerciselength {
    int exerciselength = 0;

    for (CircuitModel element in circuits) {
      exerciselength += element.exerciselength;
    }
    return exerciselength;
  }
}
