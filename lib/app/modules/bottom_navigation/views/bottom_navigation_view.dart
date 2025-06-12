import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/bottom_navigation_controller.dart';

class BottomNavigationView extends GetView<BottomNavigationController> {
  const BottomNavigationView({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: controller.pages.elementAt(controller.currentIndex.value),
        bottomNavigationBar: BottomNavigationBar(
          onTap: (currentIndex) {
            controller.setPage(currentIndex);
          },
          elevation: 0,
          selectedItemColor: Color(0xff39AFEA),
          unselectedItemColor: Colors.grey,
          items: [
            BottomNavigationBarItem(
              activeIcon: Image.asset(
                'assets/images/home.png',
                width: 24,
                height: 24,
                color: Color(0xff39AFEA),
              ),
              icon: Image.asset(
                'assets/images/home.png',
                width: 24,
                height: 24,
                color: Colors.grey,
              ),
              label: 'Beranda',
            ),
            BottomNavigationBarItem(
              activeIcon: Image.asset(
                'assets/images/monitor_bottom.png',
                width: 24,
                height: 24,
                color: Color(0xff39AFEA),
              ),
              icon: Image.asset(
                'assets/images/monitor_bottom.png',
                width: 24,
                height: 24,
                color: Colors.grey,
              ),
              label: 'Monitoring',
            ),
          ],

          currentIndex: controller.currentIndex.value,
        ),
      ),
    );
  }
}
