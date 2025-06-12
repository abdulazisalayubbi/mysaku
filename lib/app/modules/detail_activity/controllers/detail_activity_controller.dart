import 'package:flutter_tts/flutter_tts.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:mysaku/app/helpers/flutter_tts_helpers.dart';

import '../../../data/model/activity_finished.dart' show ActivityFinished;

class DetailActivityController extends GetxController {
  //TODO: Implement DetailActivityController
  FlutterTtsHelpers flutterTtsHelpers = FlutterTtsHelpers();
  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
    flutterTtsHelpers.configureTts();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
  void finishActivity(int idActivity) async {
    final box = Hive.box<ActivityFinished>('activity_finished');

    final today = DateTime.now();
    final todayString = "${today.year}-${today.month}-${today.day}";

    final alreadyExistsToday = box.values.any((element) {
      final sameActivity = element.idActivity == idActivity;
      final date = element.dateTime;
      final dateString = "${date.year}-${date.month}-${date.day}";
      return sameActivity && dateString == todayString;
    });

    if (alreadyExistsToday) {
      Get.back();

      Get.snackbar(
        "Sudah Dikerjakan",
        "Aktifitas ini hanya bisa diselesaikan sekali per hari",
      );
      flutterTtsHelpers.speakText(
        "Mohon maaf kamu sudah mengerjakan aktifitas ini, kembali lagi besok hari",
      );
      return;
    }

    final finished = ActivityFinished(
      idActivity: idActivity,
      dateTime: DateTime.now(),
    );
    await box.add(finished);

    Get.back();
    Get.snackbar("Berhasil", "Aktifitas selesai dan dicatat!");
  }
}
