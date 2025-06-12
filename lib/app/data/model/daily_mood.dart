import 'package:hive/hive.dart';

part 'daily_mood.g.dart';

@HiveType(typeId: 2)
class DailyMood extends HiveObject {
  @HiveField(0)
  int idDailyMood;

  @HiveField(1)
  String status;

  @HiveField(2)
  String keterangan;
  @HiveField(3)
  DateTime date;

  DailyMood({
    required this.idDailyMood,
    required this.status,
    required this.keterangan,
    required this.date,
  });
}
