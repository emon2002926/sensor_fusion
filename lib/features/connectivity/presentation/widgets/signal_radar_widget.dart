import 'dart:math';
import 'package:flutter/material.dart';
import '../../domain/entities/connectivity_data.dart';

class SignalRadarWidget extends StatefulWidget {
  final List<BluetoothDeviceInfo> devices;
  final bool isScanning;

  const SignalRadarWidget({
    super.key,
    required this.devices,
    required this.isScanning,
  });

  @override
  State<SignalRadarWidget> createState() => _SignalRadarWidgetState();
}

class _SignalRadarWidgetState extends State<SignalRadarWidget>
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

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'BLUETOOTH RADAR',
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
            size: const Size(260, 260),
            painter: _RadarPainter(
              sweepAngle: _controller.value * 2 * pi,
              devices: widget.devices,
              isScanning: widget.isScanning,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          widget.isScanning
              ? '${widget.devices.length} DEVICE(S) FOUND'
              : 'TAP SCAN TO START',
          style: const TextStyle(
            color: Colors.white38,
            fontSize: 10,
            letterSpacing: 3,
          ),
        ),
      ],
    );
  }
}

class _RadarPainter extends CustomPainter {
  final double sweepAngle;
  final List<BluetoothDeviceInfo> devices;
  final bool isScanning;

  _RadarPainter({
    required this.sweepAngle,
    required this.devices,
    required this.isScanning,
  });

  static const _color = Color(0xFF00E5FF);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxR = size.width / 2;

    // Rings
    for (int i = 1; i <= 4; i++) {
      canvas.drawCircle(
        center,
        maxR * i / 4,
        Paint()
          ..color = _color.withOpacity(0.1)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
    }

    // Cross lines
    final linePaint = Paint()
      ..color = _color.withOpacity(0.1)
      ..strokeWidth = 1;
    canvas.drawLine(Offset(center.dx, 0), Offset(center.dx, size.height), linePaint);
    canvas.drawLine(Offset(0, center.dy), Offset(size.width, center.dy), linePaint);

    if (isScanning) {
      // Sweep gradient
      final sweepPaint = Paint()
        ..shader = SweepGradient(
          startAngle: sweepAngle - 1.2,
          endAngle: sweepAngle,
          colors: [Colors.transparent, _color.withOpacity(0.4)],
        ).createShader(Rect.fromCircle(center: center, radius: maxR));

      canvas.drawCircle(center, maxR, sweepPaint);

      // Sweep line
      canvas.drawLine(
        center,
        Offset(
          center.dx + maxR * cos(sweepAngle),
          center.dy + maxR * sin(sweepAngle),
        ),
        Paint()
          ..color = _color.withOpacity(0.8)
          ..strokeWidth = 1.5,
      );
    }

    // Device dots — place by rssi distance from center
    final rng = Random(42); // stable positions per session
    for (int i = 0; i < devices.length; i++) {
      final device = devices[i];
      // Map rssi -100..-30 → distance from center
      final normalized = ((device.rssi + 100) / 70).clamp(0.1, 0.95);
      final angle = rng.nextDouble() * 2 * pi;
      final r = maxR * (1 - normalized); // stronger = closer to center
      final pos = Offset(
        center.dx + r * cos(angle),
        center.dy + r * sin(angle),
      );

      // Dot
      canvas.drawCircle(pos, 5, Paint()..color = _color);
      // Glow
      canvas.drawCircle(
        pos,
        10,
        Paint()..color = _color.withOpacity(0.2),
      );
    }

    // Center dot
    canvas.drawCircle(center, 4, Paint()..color = _color);
  }

  @override
  bool shouldRepaint(covariant _RadarPainter old) =>
      old.sweepAngle != sweepAngle || old.devices.length != devices.length;
}