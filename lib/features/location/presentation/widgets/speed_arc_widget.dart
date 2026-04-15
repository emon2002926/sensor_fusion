import 'dart:math';
import 'package:flutter/material.dart';
import '../../domain/entities/location_data.dart';

class SpeedArcWidget extends StatelessWidget {
  final double speedKmh;
  final SpeedState speedState;

  const SpeedArcWidget({
    super.key,
    required this.speedKmh,
    required this.speedState,
  });

  static const double _maxKmh = 120;

  Color get _stateColor {
    switch (speedState) {
      case SpeedState.still:   return Colors.white24;
      case SpeedState.walking: return const Color(0xFF69FF47);
      case SpeedState.jogging: return const Color(0xFFFFCC44);
      case SpeedState.driving: return const Color(0xFF00E5FF);
      case SpeedState.fast:    return const Color(0xFFFF4C4C);
    }
  }

  String get _stateLabel {
    switch (speedState) {
      case SpeedState.still:   return 'STILL';
      case SpeedState.walking: return 'WALKING';
      case SpeedState.jogging: return 'JOGGING';
      case SpeedState.driving: return 'DRIVING';
      case SpeedState.fast:    return 'FAST';
    }
  }

  @override
  Widget build(BuildContext context) {
    final normalized = (speedKmh / _maxKmh).clamp(0.0, 1.0);

    return Column(
      children: [
        const Text(
          'SPEED',
          style: TextStyle(
            color: Colors.white38,
            fontSize: 11,
            letterSpacing: 4,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: 200,
          height: 120,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              // Arc background + fill
              CustomPaint(
                size: const Size(200, 120),
                painter: _ArcPainter(
                  progress: normalized,
                  color: _stateColor,
                ),
              ),
              // Speed text
              Positioned(
                bottom: 8,
                child: Column(
                  children: [
                    Text(
                      speedKmh.toStringAsFixed(1),
                      style: TextStyle(
                        color: _stateColor,
                        fontSize: 32,
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    Text(
                      'km/h  ·  $_stateLabel',
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 10,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ArcPainter extends CustomPainter {
  final double progress;
  final Color color;

  _ArcPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2 - 10;
    const startAngle = pi;
    const sweepAngle = pi;

    // Background arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      Paint()
        ..color = Colors.white10
        ..strokeWidth = 12
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    // Progress arc
    if (progress > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle * progress,
        false,
        Paint()
          ..color = color
          ..strokeWidth = 12
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..maskFilter = MaskFilter.blur(BlurStyle.solid, 2),
      );
    }

    // Speed marker dot
    final markerAngle = startAngle + sweepAngle * progress;
    final markerPos = Offset(
      center.dx + radius * cos(markerAngle),
      center.dy + radius * sin(markerAngle),
    );
    canvas.drawCircle(markerPos, 7, Paint()..color = color);
    canvas.drawCircle(
      markerPos, 12,
      Paint()..color = color.withOpacity(0.25),
    );
  }

  @override
  bool shouldRepaint(covariant _ArcPainter old) =>
      old.progress != progress || old.color != color;
}