// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'circuit_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CircuitModelAdapter extends TypeAdapter<CircuitModel> {
  @override
  final int typeId = 8;

  @override
  CircuitModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CircuitModel(
      id: fields[0] as String?,
      name: fields[1] as String?,
      label: fields[2] as String?,
      isNormalSet: fields[3] as bool,
      createdAt: fields[4] as String?,
      updatedAt: fields[5] as String?,
      exerciseList: (fields[6] as List).cast<ExerciseModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, CircuitModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.label)
      ..writeByte(3)
      ..write(obj.isNormalSet)
      ..writeByte(4)
      ..write(obj.createdAt)
      ..writeByte(5)
      ..write(obj.updatedAt)
      ..writeByte(6)
      ..write(obj.exerciseList);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CircuitModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CircuitModelImpl _$$CircuitModelImplFromJson(Map<String, dynamic> json) =>
    _$CircuitModelImpl(
      id: json['_id'] as String?,
      name: json['name'] as String?,
      label: json['label'] as String?,
      isNormalSet: json['isNormalSet'] as bool? ?? false,
      createdAt: json['createdAt'] as String? ?? "created_at",
      updatedAt: json['updatedAt'] as String? ?? "updated_at",
      exerciseList: (json['workouts'] as List<dynamic>?)
              ?.map((e) => ExerciseModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$CircuitModelImplToJson(_$CircuitModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'label': instance.label,
      'isNormalSet': instance.isNormalSet,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'workouts': instance.exerciseList,
    };
