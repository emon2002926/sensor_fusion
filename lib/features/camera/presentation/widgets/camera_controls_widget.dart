import 'package:flutter/material.dart';

class CameraControlsWidget extends StatelessWidget {
  final bool isFlashOn;
  final bool isFrontCamera;
  final bool isRecording;
  final VoidCallback onFlashToggle;
  final VoidCallback onCameraSwitch;
  final VoidCallback onCapture;
  final VoidCallback onRecordToggle;

  const CameraControlsWidget({
    super.key,
    required this.isFlashOn,
    required this.isFrontCamera,
    required this.isRecording,
    required this.onFlashToggle,
    required this.onCameraSwitch,
    required this.onCapture,
    required this.onRecordToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
      color: Colors.black87,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Flash
          _ControlButton(
            icon: isFlashOn ? Icons.flash_on : Icons.flash_off,
            color: isFlashOn ? Colors.amber : Colors.white,
            onTap: onFlashToggle,
          ),
          // Record
          _ControlButton(
            icon: isRecording ? Icons.stop_circle_outlined : Icons.videocam_outlined,
            color: isRecording ? Colors.red : Colors.white,
            onTap: onRecordToggle,
          ),
          // Shutter
          _ShutterButton(onTap: onCapture),
          // Switch camera
          _ControlButton(
            icon: Icons.flip_camera_ios_outlined,
            color: Colors.white,
            onTap: onCameraSwitch,
          ),
          // Placeholder for symmetry
          const SizedBox(width: 48),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ControlButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white10,
        ),
        child: Icon(icon, color: color, size: 22),
      ),
    );
  }
}

class _ShutterButton extends StatefulWidget {
  final VoidCallback onTap;
  const _ShutterButton({required this.onTap});

  @override
  State<_ShutterButton> createState() => _ShutterButtonState();
}

class _ShutterButtonState extends State<_ShutterButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scale = Tween(begin: 1.0, end: 0.85).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTap() async {
    await _controller.forward();
    await _controller.reverse();
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _onTap,
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 3),
            color: Colors.white24,
          ),
          child: Center(
            child: Container(
              width: 56,
              height: 56,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}