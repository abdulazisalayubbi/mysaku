import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/daily_activity_controller.dart';

class DailyActivityView extends GetView<DailyActivityController> {
  const DailyActivityView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(DailyActivityController());

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return GetBuilder(
      init: DailyActivityController(),
      initState: (_) {
        controller.flutterTtsHelpers.speakText("Bagaimana perasaanmu hari ini");
      },
      builder: (context) {
        return Scaffold(
          backgroundColor: const Color(0xFFF9F9F9),
          appBar: AppBar(),
          body: SafeArea(
            child: Stack(
              children: [
                // ✅ Responsive Background Image
                Positioned(
                  top: -screenHeight * 0.08,
                  left: 0,
                  right: 0,
                  child: Image.asset(
                    'assets/images/daily.png',
                    width: screenWidth,
                    fit: BoxFit.contain,
                  ),
                ),

                // ✅ Responsive Emoji Stack (di kanan bawah layar)
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: screenWidth * 0.08,
                      top: screenHeight * 0.25,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children:
                          controller.emoticon
                              .map(
                                (e) => emotionIcon(
                                  e.emotion ?? "",
                                  e.description ?? "",
                                ),
                              )
                              .toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget emotionIcon(String asset, String description) {
    return GestureDetector(
      onTap: () {
        controller.saveMood(description, asset, description, DateTime.now());
        Get.back();
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              blurRadius: 4,
              color: Colors.black12,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: Image.asset(asset, width: 40, height: 40),
      ),
    );
  }
}
