import 'package:flutter/material.dart';

class Sensor {
  String name;
  double value;
  double min;
  double max;
  IconData icon;

  Sensor({
    required this.name,
    required this.value,
    required this.min,
    required this.max,
    required this.icon,
  });
}
