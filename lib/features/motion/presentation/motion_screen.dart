import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/motion_bloc.dart';
import 'widgets/tilt_ball_widget.dart';
import 'widgets/gyro_ring_widget.dart';

class MotionScreen extends StatefulWidget {
  const MotionScreen({super.key});

  @override
  State<MotionScreen> createState() => _MotionScreenState();
}

class _MotionScreenState extends State<MotionScreen> {
  @override
  void initState() {
    super.initState();
    context.read<MotionBloc>().add(MotionStreamStarted());
  }

  @override
  void dispose() {
    context.read<MotionBloc>().add(MotionStreamStopped());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'MOTION',
          style: TextStyle(
            color: Colors.white,
            fontSize: 13,
            letterSpacing: 6,
            fontWeight: FontWeight.w300,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<MotionBloc, MotionState>(
        builder: (context, state) {
          if (state is MotionInitial) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white24),
            );
          }

          if (state is MotionUnavailable) {
            return const Center(
              child: Text(
                'Motion sensors unavailable\non this device',
                style: TextStyle(color: Colors.white38),
                textAlign: TextAlign.center,
              ),
            );
          }

          if (state is MotionLive) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Column(
                children: [
                  // Tilt ball — reacts to accelerometer
                  TiltBallWidget(
                    roll: state.data.roll,
                    pitch: state.data.pitch,
                  ),
                  const SizedBox(height: 48),
                  // Divider
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Row(
                      children: [
                        Expanded(child: Divider(color: Colors.white12)),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            '////',
                            style: TextStyle(color: Colors.white12),
                          ),
                        ),
                        Expanded(child: Divider(color: Colors.white12)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 48),
                  // Gyro rings — react to rotation
                  GyroRingWidget(
                    gyroX: state.data.gyroX,
                    gyroY: state.data.gyroY,
                    gyroZ: state.data.gyroZ,
                  ),
                  const SizedBox(height: 32),
                  // Shake indicator
                  _ShakeMeter(magnitude: state.data.shakeMagnitude),
                  const SizedBox(height: 40),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _ShakeMeter extends StatelessWidget {
  final double magnitude;
  const _ShakeMeter({required this.magnitude});

  @override
  Widget build(BuildContext context) {
    // 9.8² ≈ 96 at rest (gravity), clamp to useful range
    final normalized = ((magnitude - 90) / 200).clamp(0.0, 1.0);
    final isShaking = normalized > 0.3;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 48),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'SHAKE',
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 10,
                  letterSpacing: 3,
                ),
              ),
              Text(
                isShaking ? 'ACTIVE' : 'STILL',
                style: TextStyle(
                  color: isShaking ? const Color(0xFF00E5FF) : Colors.white24,
                  fontSize: 10,
                  letterSpacing: 3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: normalized,
              minHeight: 6,
              backgroundColor: Colors.white10,
              valueColor: AlwaysStoppedAnimation(
                isShaking ? const Color(0xFF00E5FF) : Colors.white24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}