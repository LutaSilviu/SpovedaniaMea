// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spovedanie.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SpovedanieAdapter extends TypeAdapter<Spovedanie> {
  @override
  final int typeId = 2;

  @override
  Spovedanie read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Spovedanie(
      data: fields[0] as DateTime,
      pacateSpovedite: (fields[1] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, Spovedanie obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.data)
      ..writeByte(1)
      ..write(obj.pacateSpovedite);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SpovedanieAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
