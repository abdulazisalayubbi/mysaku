import 'package:flutter_tts/flutter_tts.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:mysaku/app/helpers/flutter_tts_helpers.dart';
import '../../../data/model/daily_mood.dart';

class Emoticon {
  String? emotion;
  String? description;
  Emoticon({this.emotion, this.description});
}

class DailyActivityController extends GetxController {
  final List<Emoticon> emoticon = [
    Emoticon(emotion: "assets/images/superstar.png", description: "Senang"),
    Emoticon(emotion: "assets/images/confusing.png", description: "Kecewa"),
    Emoticon(emotion: "assets/images/angry.png", description: "Marah"),
    Emoticon(emotion: "assets/images/sad.png", description: "Sedih"),
  ];

  late Box<DailyMood> moodBox;
  FlutterTtsHelpers flutterTtsHelpers = FlutterTtsHelpers();

  @override
  void onInit() {
    super.onInit();
    flutterTtsHelpers.configureTts();
    moodBox = Hive.box<DailyMood>('daily_mood');
  }

  /// Cek apakah sudah mengisi mood hari ini
  bool hasSubmittedToday() {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    return moodBox.values.any((e) {
      final savedDate = DateFormat('yyyy-MM-dd').format(e.date);
      return savedDate == today;
    });
  }

  /// Simpan mood ke Hive
  Future<void> saveMood(
    String status,
    String emotionLabel,
    String keterangan,
    DateTime date,
  ) async {
    final now = DateTime.now();

    if (hasSubmittedToday()) {
      Get.snackbar('Sudah Diisi', 'Kamu sudah memilih perasaan hari ini.');
      return;
    }

    final mood = DailyMood(
      idDailyMood: now.millisecondsSinceEpoch,
      status: status,
      keterangan: keterangan, // disimpan sebagai string tanggal
      date: date,
    );

    await moodBox.add(mood);
    Get.snackbar('Berhasil', 'Mood kamu hari ini tersimpan: $keterangan');
  }
}
