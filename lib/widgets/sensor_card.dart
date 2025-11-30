import 'package:flutter/material.dart';
import '../models/Sensor.dart';

class SensorCard extends StatelessWidget {
  final Sensor sensor;
  final VoidCallback onTap;

  const SensorCard({super.key, required this.sensor, required this.onTap});

  Color _color() {
    if (sensor.value < sensor.min) return Colors.red;
    if (sensor.value > sensor.max) return Colors.orange;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        color: _color(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(sensor.icon, size: 50, color: Colors.white),
            const SizedBox(height: 10),
            Text(sensor.name, style: const TextStyle(color: Colors.white)),
            Text(
              sensor.value.toStringAsFixed(1),
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
