import 'dart:math';
import 'package:flutter/material.dart';
import '../../domain/entities/environment_data.dart';

class PressureWaveWidget extends StatefulWidget {
  final double pressure;
  final WeatherPressureState state;
  final double altitude;

  const PressureWaveWidget({
    super.key,
    required this.pressure,
    required this.state,
    required this.altitude,
  });

  @override
  State<PressureWaveWidget> createState() => _PressureWaveWidgetState();
}

class _PressureWaveWidgetState extends State<PressureWaveWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color get _stateColor {
    switch (widget.state) {
      case WeatherPressureState.stormy:
        return const Color(0xFFFF4C4C);
      case WeatherPressureState.rainy:
        return const Color(0xFF4C8FFF);
      case WeatherPressureState.cloudy:
        return const Color(0xFF8F8FFF);
      case WeatherPressureState.clear:
        return const Color(0xFF69FF47);
      case WeatherPressureState.unknown:
        return Colors.white24;
    }
  }

  String get _stateLabel {
    switch (widget.state) {
      case WeatherPressureState.stormy: return 'STORMY';
      case WeatherPressureState.rainy:  return 'RAINY';
      case WeatherPressureState.cloudy: return 'CLOUDY';
      case WeatherPressureState.clear:  return 'CLEAR';
      case WeatherPressureState.unknown: return '---';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'BAROMETER',
          style: TextStyle(
            color: Colors.white38,
            fontSize: 11,
            letterSpacing: 4,
          ),
        ),
        const SizedBox(height: 16),
        AnimatedBuilder(
          animation: _controller,
          builder: (_, __) => CustomPaint(
            size: const Size(double.infinity, 120),
            painter: _WavePainter(
              phase: _controller.value * 2 * pi,
              color: _stateColor,
              // normalize pressure 970–1040 hPa to wave amplitude
              amplitude: ((widget.pressure - 970) / 70).clamp(0.1, 1.0),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Pressure + altitude row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _ReadoutCard(
              label: 'PRESSURE',
              value: '${widget.pressure.toStringAsFixed(1)} hPa',
              color: _stateColor,
            ),
            _ReadoutCard(
              label: 'ALTITUDE',
              value: '${widget.altitude.toStringAsFixed(0)} m',
              color: Colors.white54,
            ),
            _ReadoutCard(
              label: 'CONDITION',
              value: _stateLabel,
              color: _stateColor,
            ),
          ],
        ),
      ],
    );
  }
}

class _WavePainter extends CustomPainter {
  final double phase;
  final Color color;
  final double amplitude;

  _WavePainter({
    required this.phase,
    required this.color,
    required this.amplitude,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final maxAmp = size.height * 0.35 * amplitude;
    final midY = size.height / 2;

    // Wave fill
    final fillPath = Path();
    fillPath.moveTo(0, size.height);
    for (double x = 0; x <= size.width; x++) {
      final y = midY +
          sin((x / size.width * 2 * pi) + phase) * maxAmp +
          sin((x / size.width * 4 * pi) + phase * 1.3) * maxAmp * 0.3;
      fillPath.lineTo(x, y);
    }
    fillPath.lineTo(size.width, size.height);
    fillPath.close();

    canvas.drawPath(
      fillPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color.withOpacity(0.3), color.withOpacity(0.02)],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );

    // Wave line
    final linePath = Path();
    for (double x = 0; x <= size.width; x++) {
      final y = midY +
          sin((x / size.width * 2 * pi) + phase) * maxAmp +
          sin((x / size.width * 4 * pi) + phase * 1.3) * maxAmp * 0.3;
      x == 0 ? linePath.moveTo(x, y) : linePath.lineTo(x, y);
    }

    canvas.drawPath(
      linePath,
      Paint()
        ..color = color.withOpacity(0.8)
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _WavePainter old) =>
      old.phase != phase || old.amplitude != amplitude;
}

class _ReadoutCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _ReadoutCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white24,
            fontSize: 9,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 13,
            fontFamily: 'monospace',
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}