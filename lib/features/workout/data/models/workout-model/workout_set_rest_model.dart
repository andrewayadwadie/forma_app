// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import '../circuit-model/circuit_model.dart';
part 'workout_set_rest_model.freezed.dart';
part 'workout_set_rest_model.g.dart';

@freezed
class SetRestModel with _$SetRestModel {
  const SetRestModel._();
  const factory SetRestModel({
    @JsonKey(name: '_id') String? id,
    @Default(true) bool isNormalSet,
    @Default(true) bool isRest,
    @Default(false) bool isFinished,
    String? circuitName,
    String? circuitLabel,
    CircuitModel? circuitModel,
    int? restInSeconds,
    int? currentSetNumber,
    int? circuitLength,
    int? circuitIndex,
    int? exerciseIndex,
    int? setIndex,
  }) = _SetRestModel;
  factory SetRestModel.fromJson(Map<String, dynamic> json) =>
      _$SetRestModelFromJson(json);
}
