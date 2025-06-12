import 'dart:async';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:mysaku/app/helpers/flutter_tts_helpers.dart';

import '../../../data/model/daily_mood.dart';
import '../../../helpers/daily_check_helpers.dart';
import '../../daily_activity/views/daily_activity_view.dart';

class HomeController extends GetxController {
  final currentDate = DateTime.now().obs;

  @override
  void onInit() {
    super.onInit();
    // deleteLatestMood();

    flutterTtsHelpers.speakText(
      "SELANJUTNYA, klik pengingat Waktu pada symbol jam bagian atas untuk mengatur Waktu kegiatanmu, ATAU, klik monitoring gambar komputer bagian Bawah untuk melihat pencapaianmu",
    );
    // checkDailyMood();
    flutterTtsHelpers.configureTts();
  }

  void checkDailyMood() async {
    Future.delayed(Duration.zero, () {
      if (DailyCheckHelper.shouldShowDailyActivity()) {
        Get.to(() => const DailyActivityView());
      }
    });
  }

  void deleteLatestMood() {
    final box = Hive.box<DailyMood>('daily_mood');

    if (box.isNotEmpty) {
      final latestKey = box.keys.last;
      box.delete(latestKey);
    } else {}
  }

  final flutterTtsHelpers = FlutterTtsHelpers(); // sesuaikan jika perlu
}
