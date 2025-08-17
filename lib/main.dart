import 'package:flutter/material.dart';
import 'package:hidratacion/Controllers/Controller.dart';
import 'screens/smartwatch.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const ResponsivePedometer(),
    );
  }
}

class ResponsivePedometer extends StatelessWidget {
  const ResponsivePedometer({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        if (width < 300) {
          // 📱 Resolución muy pequeña → smartwatch
          return PedometerWatchCard(
            steps: 6800,
            distanceKm: 5.24,
            calories: 418,
            activeTime: const Duration(hours: 1, minutes: 26),
          );
        } else {
          // 📱 Pantalla normal → smartphone
          return PedometerController();
        }
      },
    );
  }
}
