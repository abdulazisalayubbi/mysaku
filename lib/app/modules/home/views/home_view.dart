import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mysaku/services/notif_service.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HomeView'), centerTitle: true),
      body: Center(
        child: ElevatedButton(
          child: Text('HomeView is working'),
          onPressed: () {
            NotifService().scheduleNotification(
              title: "Saat nya makan woi",
              body: "Halo saat nya makan",
              hour: 17,
              minutes: 15,
            );
          },
        ),
      ),
    );
  }
}
