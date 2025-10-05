// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'tdee_model.freezed.dart';

@freezed
class TdeeModel with _$TdeeModel {
  const TdeeModel._();

  const factory TdeeModel({
    int? calories,
    int? carbs,
    int? protein,
    int? fat,
  }) = _TdeeModel;
}
