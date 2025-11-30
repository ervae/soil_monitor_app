import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:soil_monitor_app/main.dart';

void main() {
  testWidgets('Dashboard smoke test', (tester) async {
    await tester.pumpWidget(const SoilMonitorApp());

    expect(find.text('Toprak Sensör Dashboard'), findsOneWidget);
    expect(find.text('Toprak Nem'), findsOneWidget);
  });
}
