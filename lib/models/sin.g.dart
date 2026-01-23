// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sin.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SinAdapter extends TypeAdapter<Sin> {
  @override
  final int typeId = 0;

  @override
  Sin read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Sin(
      id: fields[0] as String,
      name: fields[1] as String,
      category: fields[2] as int,
      custom: fields[3] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, Sin obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.category)
      ..writeByte(3)
      ..write(obj.custom);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SinAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
