// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import 'supscrition_set.dart';

part 'subscription_workout_completed.freezed.dart';
part 'subscription_workout_completed.g.dart';

@freezed
class SubscriptionWorkoutCompleted with _$SubscriptionWorkoutCompleted {
  const SubscriptionWorkoutCompleted._();

  const factory SubscriptionWorkoutCompleted({
    @JsonKey(name: "_id") required String id,
    @Default(0) int weekNumber,
    @Default(0) int dayNumber,
    @Default(0) int circuitIndex,
    @Default(0) int workoutIndex,
    @Default(true) bool isCompleted,
    List<SubscriptionSet>? sets,
  }) = _SubscriptionWorkoutCompleted;

  factory SubscriptionWorkoutCompleted.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionWorkoutCompletedFromJson(json);
}
