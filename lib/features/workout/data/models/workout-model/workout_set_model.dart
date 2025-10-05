// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/enums/workout_set_state.dart';

part 'workout_set_model.freezed.dart';
part 'workout_set_model.g.dart';

@freezed
class SetModel with _$SetModel {
  const SetModel._();
  const factory SetModel(
      {@JsonKey(name: "_id") String? id,
      @Default(StroyType.setType) StroyType stroyType,
      int? currentSetIndex,
      int? setNumber,
      int? setRepCount,
      int? weekNumber,
      int? dayNumber,
      String? dayImg,
      String? cuircuitName,
      String? cuircuitLabel,
      int? cuircuitIndex,
      @Default(true) bool isNormalSet,
      int? exerciseIndex,
      String? exerciseName,
      String? exerciseDescription,
      String? exerciseVideoUrl,
      @Default([]) List<String> instructions,
      int? restInSeconds,
      @Default(false) bool isCompleted,
      int? weight}) = _SetModel;
  factory SetModel.fromJson(Map<String, dynamic> json) =>
      _$SetModelFromJson(json);
}
