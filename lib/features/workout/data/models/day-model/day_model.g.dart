// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DayModelAdapter extends TypeAdapter<DayModel> {
  @override
  final int typeId = 0;

  @override
  DayModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DayModel(
      id: fields[0] as String?,
      image: fields[1] as String?,
      video: fields[2] as String?,
      overview: fields[3] as String?,
      durationInMinutes: fields[4] as int?,
      numberOfSets: fields[5] as int?,
      targetedMuscles: (fields[6] as List).cast<String>(),
      notes: (fields[7] as List).cast<NoteModel>(),
      circuits: (fields[8] as List).cast<CircuitModel>(),
      number: fields[9] as int?,
      name: fields[10] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, DayModel obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.image)
      ..writeByte(2)
      ..write(obj.video)
      ..writeByte(3)
      ..write(obj.overview)
      ..writeByte(4)
      ..write(obj.durationInMinutes)
      ..writeByte(5)
      ..write(obj.numberOfSets)
      ..writeByte(6)
      ..write(obj.targetedMuscles)
      ..writeByte(7)
      ..write(obj.notes)
      ..writeByte(8)
      ..write(obj.circuits)
      ..writeByte(9)
      ..write(obj.number)
      ..writeByte(10)
      ..write(obj.name);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DayModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DayModelImpl _$$DayModelImplFromJson(Map<String, dynamic> json) =>
    _$DayModelImpl(
      id: json['_id'] as String?,
      image: json['image'] as String?,
      video: json['video'] as String?,
      overview: json['overview'] as String?,
      durationInMinutes: (json['durationInMinutes'] as num?)?.toInt(),
      numberOfSets: (json['numberOfSets'] as num?)?.toInt(),
      targetedMuscles: (json['targetedMuscles'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      notes: (json['notes'] as List<dynamic>?)
              ?.map((e) => NoteModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      circuits: (json['circuits'] as List<dynamic>?)
              ?.map((e) => CircuitModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      number: (json['number'] as num?)?.toInt(),
      name: json['name'] as String?,
    );

Map<String, dynamic> _$$DayModelImplToJson(_$DayModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'image': instance.image,
      'video': instance.video,
      'overview': instance.overview,
      'durationInMinutes': instance.durationInMinutes,
      'numberOfSets': instance.numberOfSets,
      'targetedMuscles': instance.targetedMuscles,
      'notes': instance.notes,
      'circuits': instance.circuits,
      'number': instance.number,
      'name': instance.name,
    };
