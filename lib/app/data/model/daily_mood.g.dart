// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_mood.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DailyMoodAdapter extends TypeAdapter<DailyMood> {
  @override
  final int typeId = 2;

  @override
  DailyMood read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DailyMood(
      idDailyMood: fields[0] as int,
      status: fields[1] as String,
      keterangan: fields[2] as String,
      date: fields[3] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, DailyMood obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.idDailyMood)
      ..writeByte(1)
      ..write(obj.status)
      ..writeByte(2)
      ..write(obj.keterangan)
      ..writeByte(3)
      ..write(obj.date);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DailyMoodAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
