import 'package:flutter_tts/flutter_tts.dart';

class FlutterTtsHelpers {
  FlutterTts flutterTts = FlutterTts();
  Future<void> configureTts() async {
    await flutterTts.setLanguage('id-ID');
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.setVolume(1.0);
  }

  Future<void> speakText(String text) async {
    await flutterTts.speak(text);
  }

  void stopSpeaking() async {
    await flutterTts.stop();
  }

  Future<void> speakCurrentIndonesianTime() async {
    final now = DateTime.now();
    final hour24 = now.hour;
    final minute = now.minute;

    // Konversi 24 jam ke 12 jam
    int hour12 = hour24 % 12;
    if (hour12 == 0) hour12 = 12;

    // Tentukan label waktu
    String waktu;
    if (hour24 >= 4 && hour24 < 11) {
      waktu = 'pagi';
    } else if (hour24 >= 11 && hour24 < 15) {
      waktu = 'siang';
    } else if (hour24 >= 15 && hour24 < 18) {
      waktu = 'sore';
    } else {
      waktu = 'malam';
    }

    final text =
        'Saat ini adalah jam $hour12 '
        'lewat $minute menit $waktu';

    await flutterTts.speak(text);
  }
}
