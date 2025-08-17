import 'package:flutter/material.dart';
import 'package:hidratacion/screens/Smartphone.dart';
import 'dart:async';

import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';

class PedometerController extends StatefulWidget {
  const PedometerController({super.key});

  @override
  State<PedometerController> createState() => _PedometerControllerState();
}

class _PedometerControllerState extends State<PedometerController> {
  int steps = 0;
  int goal = 8000;

  double distanceKm = 0;
  int calories = 0;
  Duration activeTime = Duration.zero;

  double weeklyAverage = 10400;
  List<bool> weekSuccess = [true, true, false, true, true, true, false];

  StreamSubscription<StepCount>? _stepSub;
  DateTime? _startTime;

  bool _hasPermission = false;

  @override
  void initState() {
    super.initState();
    _startTime = DateTime.now();
    _checkPermissionAndInit();
  }

  Future<void> _checkPermissionAndInit() async {
    // Revisar el permiso de actividad física
    var status = await Permission.activityRecognition.status;

    if (!status.isGranted) {
      status = await Permission.activityRecognition.request();
    }

    if (status.isGranted) {
      setState(() {
        _hasPermission = true;
      });
      _initPedometer();
    } else {
      setState(() {
        _hasPermission = false;
      });
      debugPrint("❌ Permiso de actividad física denegado");
    }
  }

  void _initPedometer() {
    _stepSub = Pedometer.stepCountStream.listen(
      (StepCount event) {
        setState(() {
          steps = event.steps;

          // Suponemos: 1 paso = 0.0008 km (0.8 m)
          distanceKm = steps * 0.0008;

          // Suponemos: 1 paso = 0.04 calorías
          calories = (steps * 0.04).toInt();

          // Tiempo activo = desde que arrancó el contador
          activeTime = DateTime.now().difference(_startTime!);
        });
      },
      onError: (err) {
        debugPrint("Error en podómetro: $err");
      },
    );
  }

  @override
  void dispose() {
    _stepSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_hasPermission) {
      // Mensaje si no hay permiso
      return const Scaffold(
        body: Center(
          child: Text(
            "Necesitas dar permiso de actividad física para usar el podómetro.",
            style: TextStyle(color: Colors.white, fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ),
        backgroundColor: Color(0xFF101820),
      );
    }

    return PedometerPhoneScreen(
      steps: steps,
      goal: goal,
      distanceKm: distanceKm,
      calories: calories,
      activeTime: activeTime,
      weeklyAverage: weeklyAverage,
      weekSuccess: weekSuccess,
    );
  }
}
