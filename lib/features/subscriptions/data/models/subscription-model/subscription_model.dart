// ignore_for_file: invalid_annotation_target
import 'package:forma/features/forma/data/models/program-model/program_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'subscription_workout_completed.dart';

part 'subscription_model.freezed.dart';
part 'subscription_model.g.dart';

@freezed
class SubscriptionModel with _$SubscriptionModel {
  const SubscriptionModel._();

  const factory SubscriptionModel({
    @JsonKey(name: "_id") required String id,
    String? date,
    @Default(0) int progress,
    @Default(false) bool isFreeTrial,
    @Default(false) bool isActive,
    String? type,
    ProgramModel? package,
    List<SubscriptionWorkoutCompleted>? workoutsCompleted,
  }) = _SubscriptionModel;

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionModelFromJson(json);
}
