import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../models/Sensor.dart';

class SensorService {
  final Random _random = Random();
  Timer? _timer;

  List<Sensor> sensors = [
    Sensor(
      name: 'Toprak Nem',
      value: 50,
      min: 30,
      max: 70,
      icon: Icons.opacity,
    ),
    Sensor(
      name: 'Sıcaklık',
      value: 22,
      min: 15,
      max: 35,
      icon: Icons.thermostat,
    ),
    Sensor(name: 'pH', value: 6.5, min: 5.5, max: 7.5, icon: Icons.science),
    Sensor(name: 'Işık', value: 300, min: 100, max: 700, icon: Icons.wb_sunny),
  ];

  final Map<String, StreamController<double>> _controllers = {};

  SensorService() {
    for (var s in sensors) {
      _controllers[s.name] = StreamController<double>.broadcast();
    }
  }

  Stream<double> sensorStream(String name) => _controllers[name]!.stream;

  void startUpdating(Function(List<Sensor>) onUpdate) {
    _timer = Timer.periodic(const Duration(seconds: 2), (_) {
      for (var sensor in sensors) {
        sensor.value = (sensor.value + _random.nextInt(5) - 2)
            .clamp(sensor.min, sensor.max)
            .toDouble();

        _controllers[sensor.name]!.add(sensor.value);
      }

      onUpdate(sensors);
    });
  }

  void stopUpdating() {
    _timer?.cancel();
  }
}
