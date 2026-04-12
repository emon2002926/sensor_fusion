import 'package:flutter/material.dart';
import '../../domain/entities/environment_data.dart';

class LightMeterWidget extends StatelessWidget {
  final double lightLevel;
  final LightCondition condition;

  const LightMeterWidget({
    super.key,
    required this.lightLevel,
    required this.condition,
  });

  // Max lux we care about for UI purposes
  static const double _maxLux = 10000;

  Color get _conditionColor {
    switch (condition) {
      case LightCondition.dark:    return const Color(0xFF333366);
      case LightCondition.dim:     return const Color(0xFF6666AA);
      case LightCondition.indoor:  return const Color(0xFFFFCC44);
      case LightCondition.cloudy:  return const Color(0xFFAADDFF);
      case LightCondition.bright:  return const Color(0xFFFFEE88);
    }
  }

  String get _conditionLabel {
    switch (condition) {
      case LightCondition.dark:    return 'DARK';
      case LightCondition.dim:     return 'DIM';
      case LightCondition.indoor:  return 'INDOOR';
      case LightCondition.cloudy:  return 'OVERCAST';
      case LightCondition.bright:  return 'BRIGHT';
    }
  }

  @override
  Widget build(BuildContext context) {
    // Log scale for lux — human perception is logarithmic
    final normalized = lightLevel <= 0
        ? 0.0
        : (lightLevel.clamp(1, _maxLux) / _maxLux);

    return Column(
      children: [
        const Text(
          'AMBIENT LIGHT',
          style: TextStyle(
            color: Colors.white38,
            fontSize: 11,
            letterSpacing: 4,
          ),
        ),
        const SizedBox(height: 20),
        // The screen bg tint reacts to light level
        AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 0),
          padding: const EdgeInsets.symmetric(vertical: 32),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: _conditionColor.withOpacity(normalized * 0.25),
            border: Border.all(
              color: _conditionColor.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Column(
            children: [
              // Big lux readout
              Text(
                lightLevel > 0
                    ? '${lightLevel.toStringAsFixed(0)} lx'
                    : '--- lx',
                style: TextStyle(
                  color: _conditionColor,
                  fontSize: 36,
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.w300,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _conditionLabel,
                style: TextStyle(
                  color: _conditionColor.withOpacity(0.6),
                  fontSize: 11,
                  letterSpacing: 4,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Segmented light bar
        _LightBar(normalized: normalized, color: _conditionColor),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('0', style: TextStyle(color: Colors.white24, fontSize: 10)),
            Text('10k lx', style: TextStyle(color: Colors.white24, fontSize: 10)),
          ],
        ),
      ],
    );
  }
}

class _LightBar extends StatelessWidget {
  final double normalized;
  final Color color;

  const _LightBar({required this.normalized, required this.color});

  @override
  Widget build(BuildContext context) {
    const segments = 20;
    final filled = (normalized * segments).round();

    return Row(
      children: List.generate(segments, (i) {
        final isActive = i < filled;
        return Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 8,
            margin: const EdgeInsets.symmetric(horizontal: 1),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              color: isActive ? color.withOpacity(0.8) : Colors.white10,
            ),
          ),
        );
      }),
    );
  }
}