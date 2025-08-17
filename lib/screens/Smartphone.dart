import 'package:flutter/material.dart';

class PedometerPhoneScreen extends StatelessWidget {
  final int steps;
  final int goal;
  final double distanceKm;
  final int calories;
  final Duration activeTime;
  final double weeklyAverage;
  final List<bool> weekSuccess;

  const PedometerPhoneScreen({
    super.key,
    required this.steps,
    this.goal = 8000,
    required this.distanceKm,
    required this.calories,
    required this.activeTime,
    required this.weeklyAverage,
    required this.weekSuccess,
  });

  double get _progress => (steps / goal).clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFF101820),
      body: SafeArea(
        child: Column(
          children: [
            _Header(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _GradientCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _BigSteps(steps: steps, goal: goal),
                              _CircleIconButton(icon: Icons.pause_rounded),
                            ],
                          ),
                          const SizedBox(height: 12),
                          _ProgressBar(value: _progress),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _MetricTile(
                                icon: Icons.place_rounded,
                                labelTop: distanceKm.toStringAsFixed(2),
                                labelBottom: 'Kilómetros',
                              ),
                              _MetricTile(
                                icon: Icons.local_fire_department_rounded,
                                labelTop: calories.toString(),
                                labelBottom: 'Calorías',
                              ),
                              _MetricTile(
                                icon: Icons.access_time_rounded,
                                labelTop:
                                    '${activeTime.inHours}h ${activeTime.inMinutes % 60}m',
                                labelBottom: 'Tiempo',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _GradientCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Media diaria: ',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: Colors.white70,
                                ),
                              ),
                              Text(
                                _formatNumber(weeklyAverage),
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'pasos',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(7, (i) {
                              const days = [
                                'Lun',
                                'Mar',
                                'Mie',
                                'Jue',
                                'Vie',
                                'Sab',
                                'Dom',
                              ];
                              final ok =
                                  i < weekSuccess.length && weekSuccess[i];
                              return _DayStar(label: days[i], success: ok);
                            }),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _GradientCard(
                      height: 200,
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.directions_run_rounded,
                              size: 72,
                              color: Colors.white,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              '¡Felicidades!',
                              style: theme.textTheme.titleLarge?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'No has fallado con tu meta diaria,\nsigue así.',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _formatNumber(double n) {
    // 10400 -> 10,400
    final s = n.toStringAsFixed(0);
    final reg = RegExp(r"(\d{1,3})(?=(\d{3})+(?!\d))");
    return s.replaceAllMapped(reg, (m) => '${m[1]},');
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: const BoxDecoration(
        color: Color(0xFF0E3A66),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Row(
        children: const [
          Icon(Icons.directions_walk_rounded, color: Colors.white),
          SizedBox(width: 8),
          Text(
            'Podómetro',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _GradientCard extends StatelessWidget {
  final Widget child;
  final double? height;
  const _GradientCard({required this.child, this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0CA5D1), Color(0xFF0B7DBA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
  }
}

class _BigSteps extends StatelessWidget {
  final int steps;
  final int goal;
  const _BigSteps({required this.steps, required this.goal});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          steps.toString(),
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'de ${_format(goal)} pasos',
          style: const TextStyle(color: Colors.white70),
        ),
      ],
    );
  }

  static String _format(int n) {
    final s = n.toString();
    final reg = RegExp(r"(\d{1,3})(?=(\d{3})+(?!\d))");
    return s.replaceAllMapped(reg, (m) => '${m[1]},');
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  const _CircleIconButton({required this.icon});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0x33000000),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final double value; // 0..1
  const _ProgressBar({required this.value});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final trackHeight = 16.0;
        final radius = Radius.circular(trackHeight / 2);
        return Stack(
          children: [
            Container(
              height: trackHeight,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.all(radius),
              ),
            ),
            FractionallySizedBox(
              widthFactor: value,
              child: Container(
                height: trackHeight,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF5CF37C), Color(0xFF2BD24C)],
                  ),
                  borderRadius: BorderRadius.all(radius),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MetricTile extends StatelessWidget {
  final IconData icon;
  final String labelTop;
  final String labelBottom;
  const _MetricTile({
    required this.icon,
    required this.labelTop,
    required this.labelBottom,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              labelTop,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),
            Text(labelBottom, style: const TextStyle(color: Colors.white70)),
          ],
        ),
      ],
    );
  }
}

class _DayStar extends StatelessWidget {
  final String label;
  final bool success;
  const _DayStar({required this.label, required this.success});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: const BoxDecoration(
            color: Color(0x33000000),
            shape: BoxShape.circle,
          ),
          child: Icon(
            success ? Icons.star_rounded : Icons.star_border_rounded,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }
}
