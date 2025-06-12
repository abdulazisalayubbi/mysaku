// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_finished.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ActivityFinishedAdapter extends TypeAdapter<ActivityFinished> {
  @override
  final int typeId = 1;

  @override
  ActivityFinished read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ActivityFinished(
      idActivity: fields[0] as int,
      dateTime: fields[1] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, ActivityFinished obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.idActivity)
      ..writeByte(1)
      ..write(obj.dateTime);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ActivityFinishedAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
