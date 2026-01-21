// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pacat_zi.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PacatZiAdapter extends TypeAdapter<PacatZi> {
  @override
  final int typeId = 1;

  @override
  PacatZi read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PacatZi(
      pacatId: fields[0] as String,
      data: fields[1] as DateTime,
      spovedit: fields[2] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, PacatZi obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.pacatId)
      ..writeByte(1)
      ..write(obj.data)
      ..writeByte(2)
      ..write(obj.spovedit);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PacatZiAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
