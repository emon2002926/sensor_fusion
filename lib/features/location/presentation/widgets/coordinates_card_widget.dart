import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CoordinatesCardWidget extends StatelessWidget {
  final double latitude;
  final double longitude;
  final double altitude;
  final double accuracy;

  const CoordinatesCardWidget({
    super.key,
    required this.latitude,
    required this.longitude,
    required this.altitude,
    required this.accuracy,
  });

  String _formatCoord(double val, bool isLat) {
    final dir = isLat ? (val >= 0 ? 'N' : 'S') : (val >= 0 ? 'E' : 'W');
    return '${val.abs().toStringAsFixed(6)}° $dir';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color(0xFF0D0D0D),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          // Lat / Long
          Row(
            children: [
              Expanded(
                child: _CoordTile(
                  label: 'LATITUDE',
                  value: _formatCoord(latitude, true),
                ),
              ),
              Container(width: 1, height: 40, color: Colors.white10),
              Expanded(
                child: _CoordTile(
                  label: 'LONGITUDE',
                  value: _formatCoord(longitude, false),
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white10, height: 24),
          Row(
            children: [
              Expanded(
                child: _CoordTile(
                  label: 'ALTITUDE',
                  value: '${altitude.toStringAsFixed(1)} m',
                ),
              ),
              Container(width: 1, height: 40, color: Colors.white10),
              Expanded(
                child: _CoordTile(
                  label: 'ACCURACY',
                  value: '±${accuracy.toStringAsFixed(1)} m',
                  color: accuracy < 10
                      ? const Color(0xFF69FF47)
                      : accuracy < 30
                      ? const Color(0xFFFFCC44)
                      : const Color(0xFFFF4C4C),
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white10, height: 24),
          // Copy coordinates button
          GestureDetector(
            onTap: () {
              Clipboard.setData(ClipboardData(
                text: '$latitude, $longitude',
              ));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Coordinates copied'),
                  duration: Duration(seconds: 1),
                  backgroundColor: Color(0xFF1A1A1A),
                ),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.copy, size: 14, color: Colors.white24),
                SizedBox(width: 6),
                Text(
                  'COPY COORDINATES',
                  style: TextStyle(
                    color: Colors.white24,
                    fontSize: 10,
                    letterSpacing: 3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CoordTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _CoordTile({
    required this.label,
    required this.value,
    this.color = Colors.white70,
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
        const SizedBox(height: 6),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontFamily: 'monospace',
            fontSize: 12,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}