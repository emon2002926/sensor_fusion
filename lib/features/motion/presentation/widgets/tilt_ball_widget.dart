import 'package:flutter/material.dart';
class TiltBallWidget extends StatelessWidget {
  final double roll;   // accelX / 9.8  → -1.0 to 1.0
  final double pitch;  // accelY / 9.8  → -1.0 to 1.0

  const TiltBallWidget({
    super.key,
    required this.roll,
    required this.pitch,
  });

  @override
  Widget build(BuildContext context) {
    const boxSize = 280.0;
    const ballSize = 48.0;
    const maxOffset = (boxSize / 2) - (ballSize / 2) - 8;

    // Clamp so ball stays inside the box
    final dx = (-roll * maxOffset).clamp(-maxOffset, maxOffset);
    final dy = (-pitch * maxOffset).clamp(-maxOffset, maxOffset);

    return Column(
      children: [
        const Text(
          'TILT',
          style: TextStyle(
            color: Colors.white38,
            fontSize: 11,
            letterSpacing: 4,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: boxSize,
          height: boxSize,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: const Color(0xFF0D0D0D),
            border: Border.all(color: Colors.white12),
          ),
          child: Stack(
            children: [
              // Center crosshair
              Center(
                child: CustomPaint(
                  size: const Size(boxSize, boxSize),
                  painter: _CrosshairPainter(),
                ),
              ),
              // The ball
              AnimatedPositioned(
                duration: const Duration(milliseconds: 60),
                curve: Curves.easeOut,
                left: (boxSize / 2) + dx - (ballSize / 2),
                top: (boxSize / 2) + dy - (ballSize / 2),
                child: _Ball(size: ballSize),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _AxisReadout(roll: roll, pitch: pitch),
      ],
    );
  }
}

class _Ball extends StatelessWidget {
  final double size;
  const _Ball({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          center: Alignment(-0.3, -0.4),
          colors: [Color(0xFFFFFFFF), Color(0xFF00E5FF)],
          stops: [0.0, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00E5FF).withOpacity(0.6),
            blurRadius: 16,
            spreadRadius: 2,
          ),
        ],
      ),
    );
  }
}

class _CrosshairPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white12
      ..strokeWidth = 1;

    canvas.drawLine(
      Offset(size.width / 2, 0),
      Offset(size.width / 2, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      paint,
    );

    // Center dot
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      4,
      Paint()..color = Colors.white24,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _AxisReadout extends StatelessWidget {
  final double roll;
  final double pitch;
  const _AxisReadout({required this.roll, required this.pitch});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _Chip(label: 'X', value: roll),
        const SizedBox(width: 16),
        _Chip(label: 'Y', value: pitch),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final double value;
  const _Chip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '$label: ${value.toStringAsFixed(2)}',
        style: const TextStyle(
          color: Colors.white60,
          fontFamily: 'monospace',
          fontSize: 12,
        ),
      ),
    );
  }
}