import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mysaku/app/modules/activity/views/activity_view.dart';
import 'package:mysaku/app/modules/get_started/views/get_started_view.dart';
import 'package:mysaku/app/modules/home/views/home_view.dart';
import 'package:mysaku/app/modules/monitoring/views/monitoring_view.dart';

class BottomNavigationController extends GetxController {
  List<Widget> pages = [HomeView(), MonitoringView()];
  Rx<int> currentIndex = 0.obs;
  void setPage(index) {
    currentIndex.value = index;
  }
}
