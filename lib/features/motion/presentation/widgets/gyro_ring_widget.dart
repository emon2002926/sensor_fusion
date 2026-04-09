import 'dart:math';
import 'package:flutter/material.dart';

/// Three rings — each rotates on one gyroscope axis
class GyroRingWidget extends StatelessWidget {
  final double gyroX; // pitch ring
  final double gyroY; // roll ring
  final double gyroZ; // yaw ring

  const GyroRingWidget({
    super.key,
    required this.gyroX,
    required this.gyroY,
    required this.gyroZ,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'GYROSCOPE',
          style: TextStyle(
            color: Colors.white38,
            fontSize: 11,
            letterSpacing: 4,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: 180,
          height: 180,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Outer ring — yaw (Z axis)
              _RotatingRing(
                angle: gyroZ,
                size: 180,
                color: const Color(0xFF00E5FF),
                strokeWidth: 2.5,
                dashed: false,
              ),
              // Middle ring — pitch (X axis)
              _RotatingRing(
                angle: gyroX,
                size: 130,
                color: const Color(0xFF69FF47),
                strokeWidth: 2,
                dashed: true,
              ),
              // Inner ring — roll (Y axis)
              _RotatingRing(
                angle: gyroY,
                size: 80,
                color: const Color(0xFFFF6B6B),
                strokeWidth: 1.5,
                dashed: false,
              ),
              // Center dot
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white54,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Axis labels
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _AxisLabel(label: 'YAW', value: gyroZ, color: const Color(0xFF00E5FF)),
            const SizedBox(width: 12),
            _AxisLabel(label: 'PITCH', value: gyroX, color: const Color(0xFF69FF47)),
            const SizedBox(width: 12),
            _AxisLabel(label: 'ROLL', value: gyroY, color: const Color(0xFFFF6B6B)),
          ],
        ),
      ],
    );
  }
}

class _RotatingRing extends StatefulWidget {
  final double angle;
  final double size;
  final Color color;
  final double strokeWidth;
  final bool dashed;

  const _RotatingRing({
    required this.angle,
    required this.size,
    required this.color,
    required this.strokeWidth,
    required this.dashed,
  });

  @override
  State<_RotatingRing> createState() => _RotatingRingState();
}

class _RotatingRingState extends State<_RotatingRing> {
  double _totalAngle = 0;

  @override
  void didUpdateWidget(_RotatingRing old) {
    super.didUpdateWidget(old);
    _totalAngle += widget.angle * 0.05; // scale down raw rad/s
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedRotation(
      turns: _totalAngle / (2 * pi),
      duration: const Duration(milliseconds: 80),
      child: CustomPaint(
        size: Size(widget.size, widget.size),
        painter: _RingPainter(
          color: widget.color,
          strokeWidth: widget.strokeWidth,
          dashed: widget.dashed,
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final bool dashed;

  _RingPainter({
    required this.color,
    required this.strokeWidth,
    required this.dashed,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - strokeWidth;
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    if (!dashed) {
      // Solid arc with a notch — shows rotation direction
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        0,
        pi * 1.8, // 324° arc, leaving a gap
        false,
        paint,
      );
    } else {
      // Dashed ring
      const dashCount = 16;
      const dashAngle = (2 * pi) / dashCount;
      const gapRatio = 0.4;
      for (int i = 0; i < dashCount; i++) {
        final start = i * dashAngle;
        canvas.drawArc(
          Rect.fromCircle(center: center, radius: radius),
          start,
          dashAngle * (1 - gapRatio),
          false,
          paint,
        );
      }
    }

    // Marker dot at top of ring
    final markerPos = Offset(
      center.dx,
      center.dy - radius,
    );
    canvas.drawCircle(markerPos, strokeWidth * 1.5, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) =>
      old.color != color || old.strokeWidth != strokeWidth;
}

class _AxisLabel extends StatelessWidget {
  final String label;
  final double value;
  final Color color;

  const _AxisLabel({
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
          style: TextStyle(
            color: color,
            fontSize: 9,
            letterSpacing: 2,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value.toStringAsFixed(2),
          style: const TextStyle(
            color: Colors.white54,
            fontFamily: 'monospace',
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}