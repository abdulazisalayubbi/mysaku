import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import '../data/model/daily_mood.dart';

class DailyCheckHelper {
  static bool shouldShowDailyActivity() {
    final box = Hive.box<DailyMood>('daily_mood');
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    final hasFilledToday = box.values.any((mood) {
      final moodDate = DateFormat('yyyy-MM-dd').format(mood.date);
      return moodDate == today;
    });

    return !hasFilledToday;
  }
}
