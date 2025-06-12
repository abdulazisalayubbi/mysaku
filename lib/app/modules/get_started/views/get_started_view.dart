import 'dart:async';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:mysaku/app/routes/app_pages.dart';

import '../controllers/get_started_controller.dart';

class GetStartedView extends GetView<GetStartedController> {
  const GetStartedView({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(GetStartedController());
    return GetBuilder<GetStartedController>(
      initState: (_) {},
      builder: (context) {
        return Scaffold(
          backgroundColor: Color(0xffF4F4FB),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    controller.flutterTtsHelpers.speakText(
                      "Ini adalah gambar jam",
                    );
                  },
                  child: SizedBox(
                    width: 145,
                    height: 145,
                    child: Image.asset("assets/images/clock.png"),
                  ),
                ),
                const SizedBox(height: 39),
                Obx(
                  () => InkWell(
                    onTap: () {
                      controller.flutterTtsHelpers.speakCurrentIndonesianTime();
                    },
                    child: Text(
                      "${controller.currentDate.value.hour.toString().padLeft(2, '0')}"
                      ":${controller.currentDate.value.minute.toString().padLeft(2, '0')}",
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.bold,
                        fontSize: 40,
                        color: Color(0xff5E69EE),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 65),
                Container(
                  width: double.infinity,
                  height: 79,
                  padding: const EdgeInsets.symmetric(horizontal: 46),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            foregroundColor: Colors.white,
                            backgroundColor: const Color(0xff39AFEA),
                          ),
                          onPressed: () {
                            controller.checkDailyMood();
                          },
                          child: Text(
                            "Masuk",
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontSize: 30,
                            ),
                          ),
                        ),
                      ),
                      // Lottie di kanan bawah
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: SizedBox(
                          width: 80, // atur ukuran sesuai keinginan
                          height: 80,
                          child: Lottie.asset('assets/images/pointer.json'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
