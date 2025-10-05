// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

import '../exercise-model/exercise_model.dart';

part 'circuit_model.freezed.dart';
part 'circuit_model.g.dart';

@HiveType(typeId: 8)
@freezed
class CircuitModel with _$CircuitModel {
  const CircuitModel._();

  const factory CircuitModel({
    @HiveField(0) @JsonKey(name: "_id") String? id,
    @HiveField(1) String? name,
    @HiveField(2) String? label,
    @HiveField(3) @Default(false) bool isNormalSet,
    @HiveField(4) @Default("created_at") String? createdAt,
    @HiveField(5) @Default("updated_at") String? updatedAt,
    @HiveField(6)
    @Default([])
    @JsonKey(name: "workouts")
    List<ExerciseModel> exerciseList,
  }) = _CircuitModel;
  factory CircuitModel.fromJson(Map<String, dynamic> json) =>
      _$CircuitModelFromJson(json);
  int get exerciselength => exerciseList.length;
}
