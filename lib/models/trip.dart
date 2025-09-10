import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

class Trip {
  final String id;
  final String title;
  final String type;
  final DateTime time;
  final int stops;
  final String icon;
  final Color color;

  Trip({
    required this.id,
    required this.title,
    required this.type,
    required this.time,
    required this.stops,
    required this.icon,
    required this.color,
  });

  String get formattedTime {
    final hour = time.hour % 12;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.hour < 12 ? 'AM' : 'PM';
    return '${hour == 0 ? 12 : hour}:$minute $period';
  }
}
