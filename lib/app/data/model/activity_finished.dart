import 'package:hive/hive.dart';
part 'activity_finished.g.dart';

@HiveType(typeId: 1)
class ActivityFinished extends HiveObject {
  @HiveField(0)
  int idActivity;

  @HiveField(1)
  DateTime dateTime;

  ActivityFinished({required this.idActivity, required this.dateTime});
}
