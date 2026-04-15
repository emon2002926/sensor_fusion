import 'dart:math';
import 'package:flutter/material.dart';

class LiveCompassWidget extends StatelessWidget {
  final double heading;         // 0–360 degrees
  final String cardinal;        // N, NE, E...

  const LiveCompassWidget({
    super.key,
    required this.heading,
    required this.cardinal,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'COMPASS',
          style: TextStyle(
            color: Colors.white38,
            fontSize: 11,
            letterSpacing: 4,
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: 220,
          height: 220,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Outer ring — static tick marks
              CustomPaint(
                size: const Size(220, 220),
                painter: _CompassRingPainter(),
              ),
              // Rotating compass face
              AnimatedRotation(
                turns: -heading / 360,
                duration: const Duration(milliseconds: 150),
                curve: Curves.easeOut,
                child: CustomPaint(
                  size: const Size(220, 220),
                  painter: _CompassFacePainter(),
                ),
              ),
              // Center fixed needle pointing up
              CustomPaint(
                size: const Size(220, 220),
                painter: _NeedlePainter(),
              ),
              // Heading readout
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 60),
                  Text(
                    '${heading.toStringAsFixed(0)}°',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontFamily: 'monospace',
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  Text(
                    cardinal,
                    style: const TextStyle(
                      color: Color(0xFF00E5FF),
                      fontSize: 14,
                      letterSpacing: 4,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CompassRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2;

    // Outer circle
    canvas.drawCircle(
      center, r - 2,
      Paint()
        ..color = Colors.white12
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _CompassFacePainter extends CustomPainter {
  static const _cardinals = {0: 'N', 90: 'E', 180: 'S', 270: 'W'};

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2 - 4;

    // Tick marks every 10 degrees
    for (int deg = 0; deg < 360; deg += 10) {
      final angle = deg * pi / 180;
      final isMajor = deg % 90 == 0;
      final isMinor45 = deg % 45 == 0;
      final tickLen = isMajor ? 14.0 : (isMinor45 ? 10.0 : 6.0);

      final outer = Offset(
        center.dx + r * cos(angle - pi / 2),
        center.dy + r * sin(angle - pi / 2),
      );
      final inner = Offset(
        center.dx + (r - tickLen) * cos(angle - pi / 2),
        center.dy + (r - tickLen) * sin(angle - pi / 2),
      );

      canvas.drawLine(
        outer,
        inner,
        Paint()
          ..color = isMajor ? Colors.white70 : Colors.white24
          ..strokeWidth = isMajor ? 2 : 1,
      );
    }

    // Cardinal labels N E S W
    final textPainter = TextPainter(textDirection: TextDirection.ltr);
    _cardinals.forEach((deg, label) {
      final angle = deg * pi / 180;
      final pos = Offset(
        center.dx + (r - 28) * cos(angle - pi / 2) - 7,
        center.dy + (r - 28) * sin(angle - pi / 2) - 9,
      );
      textPainter.text = TextSpan(
        text: label,
        style: TextStyle(
          color: label == 'N' ? const Color(0xFFFF4C4C) : Colors.white70,
          fontSize: label == 'N' ? 15 : 13,
          fontWeight: FontWeight.w700,
        ),
      );
      textPainter.layout();
      textPainter.paint(canvas, pos);
    });
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _NeedlePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // Triangle needle pointing up
    final path = Path()
      ..moveTo(center.dx, center.dy - 14)
      ..lineTo(center.dx - 4, center.dy + 4)
      ..lineTo(center.dx + 4, center.dy + 4)
      ..close();

    canvas.drawPath(
      path,
      Paint()..color = const Color(0xFF00E5FF),
    );

    // Center dot
    canvas.drawCircle(
      center, 5,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}