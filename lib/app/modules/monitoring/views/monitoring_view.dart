import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:mysaku/app/data/model/daily_mood.dart';

import '../../../data/model/activity_finished.dart';
import '../controllers/monitoring_controller.dart';

class MonitoringView extends GetView<MonitoringController> {
  const MonitoringView({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<ActivityFinished>('activity_finished');
    final dailyMood = Hive.box<DailyMood>('daily_mood');
    final dayColors = {
      1: Colors.amber, // Senin
      2: Colors.red, // Selasa
      3: Colors.green, // Rabu
      4: Colors.orange, // Kamis
      5: Colors.blue, // Jumat
      6: Colors.purple, // Sabtu
      7: Colors.teal, // Minggu
    };

    final now = DateTime.now();
    final todayString = DateFormat('yyyy-MM-dd').format(now);
    final last7Days = now.subtract(const Duration(days: 6));

    final todayMood = dailyMood.values.lastWhere(
      (m) => DateFormat('yyyy-MM-dd').format(m.date) == todayString,
    );

    // Hitung aktivitas per hari (Senin = 1, Minggu = 7)
    final Map<int, int> activityCountPerDay = {};
    for (final a in box.values) {
      if (a.dateTime.isAfter(last7Days)) {
        final wd = a.dateTime.weekday;
        activityCountPerDay[wd] = (activityCountPerDay[wd] ?? 0) + 1;
      }
    }

    // Hitung max Y
    final maxYValue =
        activityCountPerDay.values.isEmpty
            ? 1
            : activityCountPerDay.values.reduce((a, b) => a > b ? a : b);

    // Posisi bintang
    final starOffsets =
        activityCountPerDay.entries.expand((entry) {
          return List.generate(entry.value, (i) {
            return Offset(entry.key.toDouble(), (i + 1).toDouble());
          });
        }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Monitoring Anak")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: 300,
                  maxHeight: (maxYValue + 2).clamp(6, 20) * 50,
                ),
                child: Stack(
                  children: [
                    ScatterChart(
                      ScatterChartData(
                        clipData: FlClipData.none(),
                        backgroundColor: Colors.white,
                        scatterSpots:
                            starOffsets
                                .map(
                                  (o) => ScatterSpot(
                                    o.dx,
                                    o.dy,
                                    dotPainter: FlDotCirclePainter(
                                      color:
                                          dayColors[o.dx.toInt()] ??
                                          Colors.black,
                                      radius: 6,
                                    ),
                                  ),
                                )
                                .toList(),

                        minX: 1,
                        maxX: 7,
                        minY: 0,
                        maxY: (maxYValue + 2).clamp(6, 20).toDouble(),
                        gridData: FlGridData(show: true),
                        borderData: FlBorderData(show: true),
                        titlesData: FlTitlesData(
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 32,
                              interval: 1,
                              getTitlesWidget: (value, meta) {
                                const days = [
                                  "",
                                  "Sen",
                                  "Sel",
                                  "Rab",
                                  "Kam",
                                  "Jum",
                                  "Sab",
                                  "Min",
                                ];
                                return SideTitleWidget(
                                  meta: meta,
                                  space: 6,
                                  child: Text(
                                    days[value.toInt()],
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                );
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 32,
                              interval: 1,
                              getTitlesWidget:
                                  (value, meta) => SideTitleWidget(
                                    meta: meta,

                                    child: Text(
                                      value.toInt().toString(),
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ),
                            ),
                          ),
                          topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                        ),
                        scatterTouchData: ScatterTouchData(enabled: false),
                      ),
                      swapAnimationDuration: const Duration(milliseconds: 300),
                      swapAnimationCurve: Curves.easeInOut,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              if (todayMood.isInBox)
                Container(
                  width: double.infinity,
                  color: Colors.white,
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      const Text(
                        "Mood Hari Ini",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Image.asset(
                        _getMoodImagePath(todayMood.status),
                        width: 64,
                        height: 64,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        todayMood.status ?? "-",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 40),

              Container(
                color: Colors.white,
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.only(bottom: 20),
                child: Column(
                  children: [
                    const Text(
                      "Motivasi",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Text(
                        _getMoodMessage(todayMood.status),
                        style: const TextStyle(fontSize: 18),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getMoodImagePath(String? mood) {
    switch (mood?.toLowerCase()) {
      case 'marah':
        return 'assets/images/angry.png';
      case 'sedih':
        return 'assets/images/sad.png';
      case 'senang':
        return 'assets/images/superstar.png';
      case 'kecewa':
        return 'assets/images/confusing.png';
      default:
        return 'assets/images/superstar.png';
    }
  }

  String _getMoodMessage(String? mood) {
    switch (mood?.toLowerCase()) {
      case 'senang':
        return 'Luar biasa, anak anda menunjukkan perkembangan sangat baik diselimuti rasa senang.';
      case 'kecewa':
        return 'Setiap langkah kecil anak tetaplah sebuah kemajuan. Luar biasa telah melakukan aktivitas meski sedang kecewa.';
      case 'sedih':
        return 'Mungkin anak anda sedang merasa sedih. Dukungan orang terdekat hari ini akan menjadi kekuatan anak esok hari.';
      case 'marah':
        return 'Anak anda menyelesaikan misi meski sedang marah. Beri waktu sejenak untuk menenangkan dirinya.';
      default:
        return 'Anak anda sedang dalam suasana hati yang unik hari ini. Tetap beri semangat dan dukungan ya!';
    }
  }
}
