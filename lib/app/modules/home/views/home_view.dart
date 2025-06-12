import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:mysaku/app/routes/app_pages.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(HomeController());
    return GetBuilder<HomeController>(
      initState: (_) {},
      builder: (context) {
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: true,
            title: Text("Beranda"),
          ),
          backgroundColor: Color(0xffF4F4FB),
          body: SingleChildScrollView(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 70),
                  InkWell(
                    onTap: () {
                      controller.flutterTtsHelpers.speakText(
                        "Ini adalah pengingat waktu",
                      );
                      Get.toNamed(Routes.ACTIVITY);
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Column(
                          children: [
                            Image.asset(
                              "assets/images/time.png",
                              width: 142,
                              height: 142,
                            ),
                            const SizedBox(height: 22),
                            Text(
                              "Pengingat waktu",
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.bold,
                                color: Color(0xff5E69EE),
                                fontSize: 24,
                              ),
                            ),
                          ],
                        ),
                        Positioned(
                          top: 20,
                          right: -20,
                          child: SizedBox(
                            width: 150,
                            height: 150,
                            child: Lottie.asset(
                              'assets/images/pointer.json',
                              repeat: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 97),
                  InkWell(
                    onTap: () {
                      controller.flutterTtsHelpers.speakText(
                        "Ini untuk melihat grafik aktifitas anak",
                      );
                      Get.toNamed(Routes.MONITORING);
                    },
                    child: Column(
                      children: [
                        Image.asset(
                          "assets/images/monitor.png",
                          width: 142,
                          height: 142,
                        ),
                        Text(
                          "Monitoring",
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            color: Color(0xff5E69EE),
                            fontSize: 24,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 150),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
