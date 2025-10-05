import 'package:freezed_annotation/freezed_annotation.dart';

part 'progress_response_model.freezed.dart';
part 'progress_response_model.g.dart';

@freezed
class ProgressResponseModel with _$ProgressResponseModel {
  const ProgressResponseModel._();

  const factory ProgressResponseModel({
    bool? success,
    String? message,
  }) = _ProgressResponseModel;
  factory ProgressResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ProgressResponseModelFromJson(json);
}
