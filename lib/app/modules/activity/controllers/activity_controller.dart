import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_iconpicker/Models/IconPack.dart';

import 'package:flutter_iconpicker/Models/icon_picker_icon.dart';
import 'package:flutter_iconpicker/flutter_iconpicker.dart'
    as FlutterIconPicker;
import 'package:get/get.dart';
import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:icon_data_parser/icon_data_parser.dart';
import 'package:image_picker/image_picker.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:mysaku/app/helpers/flutter_tts_helpers.dart';

import '../../../../services/notif_service.dart';
import '../../../data/model/activity.dart';

class ActivityController extends GetxController {
  TextEditingController titleController = TextEditingController();
  TextEditingController timeController = TextEditingController();
  TextEditingController colorTextController = TextEditingController();
  TextEditingController imageTextController = TextEditingController();
  TextEditingController iconTextController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController notificationController = TextEditingController();

  Rx<Color?> selectedColor = Colors.blue[100].obs;
  Rx<File?> selectedImage = Rx<File?>(null);
  Rx<Uint8List?> selectedImageBytes = Rx<Uint8List?>(null);

  Rx<IconData?> selectedIcon = Rx<IconData?>(null);

  final picker = ImagePicker();
  int? editingId;
  FlutterTtsHelpers flutterTtsHelpers = FlutterTtsHelpers();
  @override
  void onInit() {
    super.onInit();
    updateColorText();
    flutterTtsHelpers.configureTts();
  }

  @override
  void onClose() {
    titleController.dispose();
    timeController.dispose();
    colorTextController.dispose();
    imageTextController.dispose();
    iconTextController.dispose();
    super.onClose();
  }

  void showCreateActivity({Activity? activity}) {
    if (activity != null) {
      editingId = activity.id;
      titleController.text = activity.title;
      timeController.text = TimeOfDay.fromDateTime(
        activity.scheduleNotification,
      ).format(Get.context!);
      selectedColor.value = Color(activity.colorValue);
      selectedImageBytes.value = activity.imageBytes;
      selectedIcon.value = IconData(
        activity.iconCodePoint,
        fontFamily: activity.iconFontFamily,
      );
      imageTextController.text = activity.imagePath ?? '';
      iconTextController.text = activity.iconFontFamily ?? '';
      notificationController.text = activity.notificationSound ?? '';

      updateColorText();
    } else {
      editingId = null;
      titleController.clear();
      timeController.clear();
      descriptionController.clear();
      colorTextController.clear();
      imageTextController.clear();
      iconTextController.clear();
      notificationController.clear();
      selectedColor.value = Colors.blue[100];
      selectedImage.value = null;
      selectedImageBytes.value = null;
      selectedIcon.value = null;
    }

    showDialog(
      context: Get.context!,
      builder: (_) {
        return Dialog(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: "Aktifitas Anak",
                    ),
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: descriptionController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: "Deskripsi Aktifitas",
                      hintText: "Contoh: Belajar membaca, shalat maghrib, dll.",
                    ),
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: notificationController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: "Notifikasi Aktifitas",
                      hintText: "Contoh: Saatnya belajar.",
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: timeController,
                    readOnly: true,
                    onTap: showTimerPicker,
                    decoration: const InputDecoration(
                      labelText: "Jam Aktifitas",
                    ),
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: colorTextController,
                    readOnly: true,
                    onTap: showColorPicker,
                    decoration: InputDecoration(
                      labelText: "Warna Aktifitas",
                      suffixIcon: Obx(
                        () => Container(
                          width: 24,
                          height: 24,
                          margin: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: selectedColor.value,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black12),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: imageTextController,
                    readOnly: true,
                    onTap: pickImageFromGallery,
                    decoration: const InputDecoration(
                      labelText: "Gambar Aktifitas",
                      hintText: "Pilih gambar dari galeri",
                      suffixIcon: Icon(Icons.image),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: iconTextController,
                    readOnly: true,
                    onTap: pickIcon,
                    decoration: InputDecoration(
                      labelText: "Ikon Aktifitas",
                      hintText: "Pilih ikon dari daftar",
                      suffixIcon: Obx(
                        () =>
                            selectedIcon.value != null
                                ? Icon(selectedIcon.value)
                                : const Icon(Icons.insert_emoticon),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: saveActivity,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                    ),
                    child: Text(
                      editingId != null
                          ? "Perbarui Aktifitas"
                          : "Simpan Aktifitas",
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void showTimerPicker() async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: Get.context!,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) {
      timeController.text = pickedTime.format(Get.context!);
    }
  }

  void showColorPicker() async {
    await ColorPicker(
      color: selectedColor.value ?? Colors.red,
      onColorChanged: (Color newColor) {
        selectedColor.value = newColor;
        updateColorText();
      },
      pickersEnabled: const <ColorPickerType, bool>{
        ColorPickerType.primary: true,
        ColorPickerType.accent: true,
        ColorPickerType.wheel: true,
      },
      width: 40,
      height: 40,
      borderRadius: 20,
      spacing: 10,
      runSpacing: 10,
      heading: const Text('Pilih warna'),
      pickerTypeLabels: {
        ColorPickerType.primary: "Utama",
        ColorPickerType.accent: "Kedua",
        ColorPickerType.wheel: "Cari Warna",
      },
      title: const Text("Warna"),
      wheelDiameter: 200,
      wheelWidth: 20,
    ).showPickerDialog(Get.context!);
  }

  void updateColorText() {
    final color = selectedColor.value ?? Colors.transparent;
    colorTextController.text =
        '#${color.value.toRadixString(16).padLeft(8, '0').toUpperCase()}';
  }

  void pickImageFromGallery() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    List<int> imageBytes = await image!.readAsBytes();
    Uint8List imageUint8List = Uint8List.fromList(imageBytes);
    if (image != null) {
      final file = File(image.path);
      selectedImage.value = file;
      selectedImageBytes.value = Uint8List.fromList(imageBytes);
      imageTextController.text = image.name;
    }
  }

  Future<void> pickIcon() async {
    IconData? icon = await FlutterIconPicker.showIconPicker(
      Get.context!,
      iconPackModes: [IconPack.allMaterial],
      title: const Text("Silahkan pilih icon berikut ini"),
      adaptiveDialog: true,
      customIconPack: myCustomIcons,
    );

    if (icon != null) {
      selectedIcon.value = icon;
      iconTextController.text = icon.name ?? "";
    }
  }

  void saveActivity() async {
    final box = Hive.box<Activity>('activities');
    final now = DateTime.now();
    final timeString = timeController.text;
    final time = DateFormat.Hm('id_ID').parse(timeString);
    final schedule = DateTime(
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );
    final id =
        editingId ??
        DateTime.now().millisecondsSinceEpoch.remainder(4294967295);

    final activity = Activity(
      id: id,
      title: titleController.text,
      description: descriptionController.text,
      scheduleNotification: schedule,
      colorValue: selectedColor.value!.value,
      imageBytes: selectedImageBytes.value,
      iconCodePoint: selectedIcon.value?.codePoint ?? Icons.help.codePoint,
      iconFontFamily: selectedIcon.value?.fontFamily ?? Icons.help.fontFamily,
      imagePath: selectedImage.value?.path ?? '',
      notificationSound: notificationController.text,
    );

    await box.put(id, activity);
    await NotifService().scheduleNotification(
      id: id,
      title: activity.title,
      body: descriptionController.text,
      hour: schedule.hour,
      minutes: schedule.minute,
      payload: jsonEncode({"activityId": activity.id}),
    );

    Get.back();
    Get.snackbar(
      editingId != null ? 'Aktifitas Diperbarui' : 'Aktifitas Disimpan',
      'Notifikasi akan muncul jam ${timeController.text}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Map<String, IconData> myCustomIcons = {'Masjid': Icons.mosque};
}
