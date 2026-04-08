import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class CameraViewfinderWidget extends StatelessWidget {
  final CameraController controller;
  final double zoomLevel;
  final double minZoom;
  final double maxZoom;
  final ValueChanged<double> onZoomChanged;

  const CameraViewfinderWidget({
    super.key,
    required this.controller,
    required this.zoomLevel,
    required this.minZoom,
    required this.maxZoom,
    required this.onZoomChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onScaleUpdate: (details) {
        final newZoom = (zoomLevel * details.scale).clamp(minZoom, maxZoom);
        onZoomChanged(newZoom);
      },
      child: Stack(
        children: [
          // Full screen preview
          SizedBox.expand(
            child: FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: controller.value.previewSize!.height,
                height: controller.value.previewSize!.width,
                child: CameraPreview(controller),
              ),
            ),
          ),
          // Viewfinder grid overlay
          _GridOverlay(),
          // Zoom indicator
          Positioned(
            bottom: 120,
            left: 0,
            right: 0,
            child: _ZoomIndicator(
              zoom: zoomLevel,
              min: minZoom,
              max: maxZoom,
            ),
          ),
        ],
      ),
    );
  }
}

class _GridOverlay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: CustomPaint(painter: _GridPainter()),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.15)
      ..strokeWidth = 0.5;

    // thirds grid
    canvas.drawLine(Offset(size.width / 3, 0), Offset(size.width / 3, size.height), paint);
    canvas.drawLine(Offset(size.width * 2 / 3, 0), Offset(size.width * 2 / 3, size.height), paint);
    canvas.drawLine(Offset(0, size.height / 3), Offset(size.width, size.height / 3), paint);
    canvas.drawLine(Offset(0, size.height * 2 / 3), Offset(size.width, size.height * 2 / 3), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ZoomIndicator extends StatelessWidget {
  final double zoom;
  final double min;
  final double max;

  const _ZoomIndicator({
    required this.zoom,
    required this.min,
    required this.max,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.black45,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          '${zoom.toStringAsFixed(1)}x',
          style: const TextStyle(
            color: Colors.white,
            fontFamily: 'monospace',
            fontSize: 14,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }
}