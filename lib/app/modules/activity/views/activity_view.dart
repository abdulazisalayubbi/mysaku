import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mysaku/app/routes/app_pages.dart';

import '../../../../services/notif_service.dart';
import '../../../data/model/activity.dart';
import '../controllers/activity_controller.dart';

class ActivityView extends GetView<ActivityController> {
  const ActivityView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Kegiatan Harian")),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<Activity>('activities').listenable(),
        builder: (context, Box<Activity> box, _) {
          final activities = box.values.toList();

          if (activities.isEmpty) {
            return const Center(child: Text("Belum ada Aktifitas"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: activities.length,
            itemBuilder: (context, index) {
              final activity = activities[index];

              return GestureDetector(
                onTap: () {
                  _showActionSheet(context, activity);

                  controller.flutterTtsHelpers.speakText(
                    "Saatnya melakukan aktivitas harianmu, semangat anak hebat!",
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Color(activity.colorValue),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.memory(
                          activity.imageBytes!,
                          width: 80,
                          height: 80,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          activity.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 24,
                          ),
                        ),
                      ),
                      Text(
                        _formatTime(activity.scheduleNotification),
                        style: const TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        elevation: 0,
        onPressed: controller.showCreateActivity,
        backgroundColor: Color(0xff39AFEA),
        child: Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  String _formatTime(DateTime dt) {
    final hour = dt.hour.toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  void _showActionSheet(BuildContext context, Activity activity) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.remove_red_eye),
                title: const Text('Lihat Aktifitas'),
                onTap: () {
                  Get.back();
                  Get.toNamed(
                    Routes.DETAIL_ACTIVITY,
                    arguments: jsonEncode({"activityId": activity.id}),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.edit),
                title: const Text('Ubah Aktifitas'),
                onTap: () {
                  Get.back();

                  controller.showCreateActivity(activity: activity);
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete),
                title: const Text('Hapus Aktifitas'),
                onTap: () {
                  Navigator.pop(context); // tutup bottom sheet
                  _showDeleteConfirmation(context, activity);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDeleteConfirmation(BuildContext context, Activity activity) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text('Konfirmasi Hapus'),
            content: Text(
              'Apakah kamu yakin ingin menghapus Aktifitas "${activity.title}"?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Batal',
                  style: TextStyle(color: Colors.black),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () async {
                  Hive.box<Activity>('activities').delete(activity.id);
                  Navigator.pop(context); // tutup dialog\
                  await NotifService().cancelNotification(
                    activity.id,
                  ); // <-- Hapus notifikasi
                  Get.snackbar(
                    'Aktifitas Dihapus',
                    '"${activity.title}" berhasil dihapus',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                },
                child: const Text(
                  'Ya, Hapus',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
    );
  }
}
