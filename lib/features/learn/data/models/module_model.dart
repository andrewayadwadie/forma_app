// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'module_model.freezed.dart';
part 'module_model.g.dart';

@freezed
class ModuleModel with _$ModuleModel {
  const ModuleModel._();

  const factory ModuleModel({
    int? id,
    String? title,
    @Default([]) List<ModuleVideoModel> videosList,
    @Default([]) List<ModuleStoryModel> storiesList,
  }) = _ModuleModel;
  factory ModuleModel.fromJson(Map<String, dynamic> json) =>
      _$ModuleModelFromJson(json);
}

@freezed
class ModuleVideoModel with _$ModuleVideoModel {
  const ModuleVideoModel._();

  const factory ModuleVideoModel({
    int? id,
    String? title,
    String? videoDuration,
    String? image,
    String? avatarUrl,
  }) = _ModuleVideoModel;
  factory ModuleVideoModel.fromJson(Map<String, dynamic> json) =>
      _$ModuleVideoModelFromJson(json);
}

@freezed
class ModuleStoryModel with _$ModuleStoryModel {
  const ModuleStoryModel._();

  const factory ModuleStoryModel({
    int? id,
    String? text,
    String? thumbal,
    @Default([]) List<String> imagesUrl,
  }) = _ModuleStoryModel;
  factory ModuleStoryModel.fromJson(Map<String, dynamic> json) =>
      _$ModuleStoryModelFromJson(json);
}
