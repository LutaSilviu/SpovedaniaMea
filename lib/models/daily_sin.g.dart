// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_sin.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DailySinAdapter extends TypeAdapter<DailySin> {
  @override
  final int typeId = 1;

  @override
  DailySin read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DailySin(
      sinId: fields[0] as String,
      date: fields[1] as DateTime,
      confessed: fields[2] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, DailySin obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.sinId)
      ..writeByte(1)
      ..write(obj.date)
      ..writeByte(2)
      ..write(obj.confessed);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DailySinAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
