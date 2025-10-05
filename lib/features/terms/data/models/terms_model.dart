// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'terms_model.freezed.dart';
part 'terms_model.g.dart';

@freezed
class TermsModel with _$TermsModel {
  const TermsModel._();

  const factory TermsModel({
    String? privacyPolicy,
    String? termsAndConditions,
  }) = _TermsModel;
  factory TermsModel.fromJson(Map<String, dynamic> json) =>
      _$TermsModelFromJson(json);
}
