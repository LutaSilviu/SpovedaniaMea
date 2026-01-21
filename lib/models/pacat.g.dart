// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pacat.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PacatAdapter extends TypeAdapter<Pacat> {
  @override
  final int typeId = 0;

  @override
  Pacat read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Pacat(
      id: fields[0] as String,
      nume: fields[1] as String,
      categorie: fields[2] as int,
      custom: fields[3] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, Pacat obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.nume)
      ..writeByte(2)
      ..write(obj.categorie)
      ..writeByte(3)
      ..write(obj.custom);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PacatAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
