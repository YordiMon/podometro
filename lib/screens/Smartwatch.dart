import 'package:flutter/material.dart';

class PedometerWatchCard extends StatelessWidget {
  final int steps;
  final double distanceKm;
  final int calories;
  final Duration activeTime;
  final int goal;

  const PedometerWatchCard({
    super.key,
    required this.steps,
    required this.distanceKm,
    required this.calories,
    required this.activeTime,
    this.goal = 8000,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (steps / goal).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: Colors.blue.shade600,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: FittedBox(
            // 🔑 Ajusta el contenido al tamaño del reloj
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "$steps",
                  style: const TextStyle(
                    fontSize: 32, // Más chico
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  "de $goal pasos",
                  style: const TextStyle(fontSize: 14, color: Colors.white70),
                ),
                const SizedBox(height: 6),
                // Barra de progreso
                SizedBox(
                  width: 100, // más corto para smartwatch
                  height: 8,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      backgroundColor: Colors.white24,
                      valueColor: AlwaysStoppedAnimation(Colors.greenAccent),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                // Métricas pequeñas
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _miniInfo(
                      Icons.directions_walk,
                      "${distanceKm.toStringAsFixed(2)} km",
                    ),
                    const SizedBox(width: 8),
                    _miniInfo(Icons.local_fire_department, "$calories cal"),
                    const SizedBox(width: 8),
                    _miniInfo(Icons.timer, _formatDuration(activeTime)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _miniInfo(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.white70),
        const SizedBox(width: 2),
        Text(text, style: const TextStyle(fontSize: 12, color: Colors.white)),
      ],
    );
  }

  String _formatDuration(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes % 60;
    return "${h}h ${m}m";
  }
}
