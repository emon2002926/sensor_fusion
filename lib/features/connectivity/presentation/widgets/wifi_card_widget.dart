import 'package:flutter/material.dart';
import '../../domain/entities/connectivity_data.dart';

class WifiCardWidget extends StatelessWidget {
  final ConnectivityData data;

  const WifiCardWidget({super.key, required this.data});

  Color get _networkColor {
    switch (data.networkType) {
      case NetworkType.wifi:    return const Color(0xFF69FF47);
      case NetworkType.mobile:  return const Color(0xFFFFCC44);
      case NetworkType.none:    return Colors.white24;
      default:                  return Colors.white38;
    }
  }

  IconData get _networkIcon {
    switch (data.networkType) {
      case NetworkType.wifi:    return Icons.wifi;
      case NetworkType.mobile:  return Icons.signal_cellular_alt;
      case NetworkType.ethernet: return Icons.cable;
      case NetworkType.none:    return Icons.wifi_off;
      default:                  return Icons.device_unknown;
    }
  }

  String get _networkLabel {
    switch (data.networkType) {
      case NetworkType.wifi:    return 'WI-FI';
      case NetworkType.mobile:  return 'MOBILE';
      case NetworkType.ethernet: return 'ETHERNET';
      case NetworkType.none:    return 'OFFLINE';
      default:                  return 'UNKNOWN';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color(0xFF0D0D0D),
        border: Border.all(color: _networkColor.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status row
          Row(
            children: [
              Icon(_networkIcon, color: _networkColor, size: 20),
              const SizedBox(width: 10),
              Text(
                _networkLabel,
                style: TextStyle(
                  color: _networkColor,
                  fontSize: 12,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              // Online indicator
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: data.isConnected ? const Color(0xFF69FF47) : Colors.red,
                  boxShadow: data.isConnected
                      ? [BoxShadow(
                    color: const Color(0xFF69FF47).withOpacity(0.6),
                    blurRadius: 6,
                  )]
                      : [],
                ),
              ),
              const SizedBox(width: 6),
              Text(
                data.isConnected ? 'ONLINE' : 'OFFLINE',
                style: TextStyle(
                  color: data.isConnected
                      ? const Color(0xFF69FF47)
                      : Colors.red,
                  fontSize: 10,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),

          if (data.networkType == NetworkType.wifi) ...[
            const SizedBox(height: 16),
            const Divider(color: Colors.white12),
            const SizedBox(height: 16),
            // SSID
            _InfoRow(
              label: 'NETWORK',
              value: data.wifiName.isEmpty ? '---' : data.wifiName,
            ),
            const SizedBox(height: 10),
            // IP
            _InfoRow(
              label: 'IP ADDRESS',
              value: data.wifiIpAddress.isEmpty ? '---' : data.wifiIpAddress,
            ),
            const SizedBox(height: 16),
            // Signal strength bars
            _WifiStrengthBar(strength: data.wifiStrength),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white38,
            fontSize: 10,
            letterSpacing: 2,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white70,
            fontFamily: 'monospace',
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

class _WifiStrengthBar extends StatelessWidget {
  final WifiStrength strength;
  const _WifiStrengthBar({required this.strength});

  int get _bars {
    switch (strength) {
      case WifiStrength.excellent: return 4;
      case WifiStrength.good:      return 3;
      case WifiStrength.fair:      return 2;
      case WifiStrength.weak:      return 1;
      case WifiStrength.none:      return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text(
          'SIGNAL',
          style: TextStyle(
            color: Colors.white38,
            fontSize: 10,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(width: 12),
        Row(
          children: List.generate(4, (i) {
            final active = i < _bars;
            return Container(
              width: 8,
              height: 8 + (i * 5.0),
              margin: const EdgeInsets.symmetric(horizontal: 2),
              alignment: Alignment.bottomCenter,
              child: Container(
                width: 8,
                height: 8 + (i * 5.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  color: active
                      ? const Color(0xFF69FF47)
                      : Colors.white12,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}