// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'confession.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ConfessionAdapter extends TypeAdapter<Confession> {
  @override
  final int typeId = 2;

  @override
  Confession read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Confession(
      dateOfConfession: fields[0] as DateTime,
      sinsConfessed: (fields[1] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, Confession obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.dateOfConfession)
      ..writeByte(1)
      ..write(obj.sinsConfessed);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ConfessionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
