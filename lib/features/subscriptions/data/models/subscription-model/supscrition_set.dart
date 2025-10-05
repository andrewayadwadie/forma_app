// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'supscrition_set.freezed.dart';
part 'supscrition_set.g.dart';

@freezed
class SubscriptionSet with _$SubscriptionSet {
  const SubscriptionSet._();

  const factory SubscriptionSet({
    @JsonKey(name: "_id") required String id,
    @Default(0) int setNumber,
    @Default(0) int weight,
    @Default(0) int reps,
  }) = _SubscriptionSet;

  factory SubscriptionSet.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionSetFromJson(json);
}
