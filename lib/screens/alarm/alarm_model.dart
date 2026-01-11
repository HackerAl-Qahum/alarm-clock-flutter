

import 'package:flutter/material.dart';

class AlarmModel {
  final int id;
  final int hour;
  final int minute;
  bool isActive;
  final String label;

  AlarmModel({
    required this.id,
    required this.hour,
    required this.minute,
    this.isActive = true,
    this.label = '',
  });
}
