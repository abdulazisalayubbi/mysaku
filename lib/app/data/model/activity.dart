import 'dart:typed_data';

import 'package:hive/hive.dart';
import 'package:flutter/material.dart';

part 'activity.g.dart';

@HiveType(typeId: 0)
class Activity extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  String imagePath;

  @HiveField(2)
  String title;

  @HiveField(3)
  DateTime scheduleNotification;

  @HiveField(4)
  int colorValue;

  @HiveField(5)
  int iconCodePoint;
  @HiveField(6)
  String? iconFontFamily;

  @HiveField(7)
  Uint8List? imageBytes;
  @HiveField(8)
  String? description;
  @HiveField(9)
  String? notificationSound;

  Activity({
    required this.id,
    required this.imagePath,
    required this.title,
    required this.scheduleNotification,
    required this.colorValue,
    required this.iconCodePoint,
    required this.iconFontFamily,
    required this.imageBytes,
    required this.description,
    required this.notificationSound,
  });

  IconData get icon => IconData(iconCodePoint, fontFamily: iconFontFamily);
}
