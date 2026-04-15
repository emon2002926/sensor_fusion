import 'package:flutter/material.dart';
import '../../domain/entities/connectivity_data.dart';

class BluetoothListWidget extends StatelessWidget {
  final List<BluetoothDeviceInfo> devices;
  final bool isScanning;
  final VoidCallback onScanToggle;

  const BluetoothListWidget({
    super.key,
    required this.devices,
    required this.isScanning,
    required this.onScanToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'NEARBY DEVICES',
              style: TextStyle(
                color: Colors.white38,
                fontSize: 11,
                letterSpacing: 4,
              ),
            ),
            GestureDetector(
              onTap: onScanToggle,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isScanning
                        ? const Color(0xFF00E5FF)
                        : Colors.white24,
                  ),
                  color: isScanning
                      ? const Color(0xFF00E5FF).withOpacity(0.1)
                      : Colors.transparent,
                ),
                child: Row(
                  children: [
                    if (isScanning)
                      const SizedBox(
                        width: 10,
                        height: 10,
                        child: CircularProgressIndicator(
                          color: Color(0xFF00E5FF),
                          strokeWidth: 1.5,
                        ),
                      ),
                    if (isScanning) const SizedBox(width: 6),
                    Text(
                      isScanning ? 'SCANNING' : 'SCAN',
                      style: TextStyle(
                        color: isScanning
                            ? const Color(0xFF00E5FF)
                            : Colors.white38,
                        fontSize: 10,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (devices.isEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white12),
            ),
            child: Center(
              child: Text(
                isScanning ? 'Searching...' : 'No devices found',
                style: const TextStyle(color: Colors.white24, fontSize: 13),
              ),
            ),
          )
        else
          ...devices.map((device) => _DeviceTile(device: device)),
      ],
    );
  }
}

class _DeviceTile extends StatelessWidget {
  final BluetoothDeviceInfo device;
  const _DeviceTile({required this.device});

  Color get _rssiColor {
    if (device.rssi >= -60) return const Color(0xFF69FF47);
    if (device.rssi >= -75) return const Color(0xFFFFCC44);
    return const Color(0xFFFF6B6B);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color(0xFF0D0D0D),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Icon(
            Icons.bluetooth,
            color: _rssiColor,
            size: 18,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  device.name,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
                Text(
                  device.id,
                  style: const TextStyle(
                    color: Colors.white24,
                    fontSize: 10,
                    fontFamily: 'monospace',
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${device.rssi} dBm',
            style: TextStyle(
              color: _rssiColor,
              fontSize: 12,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }
}