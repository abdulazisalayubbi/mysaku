import 'dart:async';

import 'package:get/get.dart';

import '../../../helpers/daily_check_helpers.dart';
import '../../../helpers/flutter_tts_helpers.dart';
import '../../../routes/app_pages.dart';
import '../../daily_activity/views/daily_activity_view.dart';

class GetStartedController extends GetxController {
  final currentDate = DateTime.now().obs;
  late Timer _timer;

  @override
  void onInit() async {
    super.onInit();
    flutterTtsHelpers.configureTts();

    await flutterTtsHelpers.speakText(
      "Hai teman hebat! Yuk kita atur waktu dengan cara seru, klik tanda masuk warna biru untuk memulai ya",
    );
    _startClockUpdater();
  }

  void _startClockUpdater() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      currentDate.value = DateTime.now();
    });
  }

  @override
  void onClose() {
    _timer.cancel(); // Penting untuk hindari memory leak
    super.onClose();
  }

  void checkDailyMood() async {
    Future.delayed(Duration.zero, () {
      if (DailyCheckHelper.shouldShowDailyActivity()) {
        Get.to(() => const DailyActivityView());
      } else {
        Get.toNamed(Routes.BOTTOM_NAVIGATION);
      }
    });
  }

  final flutterTtsHelpers = FlutterTtsHelpers(); // sesuaikan jika perlu
}
