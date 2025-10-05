import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'note_model.freezed.dart';
part 'note_model.g.dart';

@HiveType(typeId: 7)
@freezed
class NoteModel with _$NoteModel {
  const NoteModel._();

  const factory NoteModel({
    @HiveField(0) @Default("_id") String? id,
    @HiveField(1) String? note,
    @HiveField(2) @Default("created_at") String? createdAt,
    @HiveField(3) @Default("updated_at") String? updatedAt,
  }) = _NoteModel;
  factory NoteModel.fromJson(Map<String, dynamic> json) =>
      _$NoteModelFromJson(json);
}
