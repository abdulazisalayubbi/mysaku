import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:lottie/lottie.dart';
import 'package:mysaku/app/data/model/activity.dart';
import 'package:mysaku/app/data/model/activity_finished.dart';

import '../controllers/detail_activity_controller.dart';

class DetailActivityView extends GetView<DetailActivityController> {
  const DetailActivityView({super.key});
  @override
  Widget build(BuildContext context) {
    final payload = jsonDecode(Get.arguments);
    final id = payload['activityId'];

    final box = Hive.box<Activity>('activities');
    final activity = box.values.firstWhere((a) => a.id == id);
    final height = MediaQuery.of(context).size.height;
    final padding = MediaQuery.of(context).padding;
    final appBarHeight = kToolbarHeight;
    final safeHeight = height - appBarHeight - padding.top - padding.bottom;

    return GetBuilder<DetailActivityController>(
      initState: (_) {
        controller.flutterTtsHelpers.speakText("${activity.notificationSound}");
      },
      builder: (context) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Detail Aktifitas'),
            centerTitle: true,
          ),
          body: Container(
            height: safeHeight,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            margin: EdgeInsets.only(top: 60),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: double.infinity,
                  height: 400,
                  margin: const EdgeInsets.symmetric(horizontal: 53.3),
                  child: ClipRRect(
                    child: Image.memory(
                      activity.imageBytes!,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  activity.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 50),
                ),
                const SizedBox(height: 22),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    // Tombol
                    SizedBox(
                      height: 60,
                      width: 150,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade300,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          controller.finishActivity(id);
                        },
                        child: const Text("Mengerjakan"),
                      ),
                    ),

                    // Pointer di atas tombol (misalnya ujung bawah pointer menyentuh tombol)
                    Positioned(
                      right: 0,
                      bottom: -5, // Sesuaikan agar pas nempel tombol
                      child: SizedBox(
                        height: 50,
                        width: 50,
                        child: Lottie.asset("assets/images/pointer.json"),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 37),
              ],
            ),
          ),
        );
      },
    );
  }
}
