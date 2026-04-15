enum NetworkType { none, wifi, mobile, ethernet, unknown }
enum WifiStrength { none, weak, fair, good, excellent }

class ConnectivityData {
  final NetworkType networkType;
  final bool isConnected;
  final String wifiName;
  final int wifiSignalStrength;   // dBm — negative, closer to 0 = stronger
  final String wifiIpAddress;
  final bool bluetoothEnabled;
  final List<BluetoothDeviceInfo> bluetoothDevices;

  const ConnectivityData({
    this.networkType = NetworkType.none,
    this.isConnected = false,
    this.wifiName = '',
    this.wifiSignalStrength = 0,
    this.wifiIpAddress = '',
    this.bluetoothEnabled = false,
    this.bluetoothDevices = const [],
  });

  WifiStrength get wifiStrength {
    if (wifiSignalStrength >= -50) return WifiStrength.excellent;
    if (wifiSignalStrength >= -60) return WifiStrength.good;
    if (wifiSignalStrength >= -70) return WifiStrength.fair;
    if (wifiSignalStrength < -70 && wifiSignalStrength != 0) return WifiStrength.weak;
    return WifiStrength.none;
  }

  ConnectivityData copyWith({
    NetworkType? networkType,
    bool? isConnected,
    String? wifiName,
    int? wifiSignalStrength,
    String? wifiIpAddress,
    bool? bluetoothEnabled,
    List<BluetoothDeviceInfo>? bluetoothDevices,
  }) {
    return ConnectivityData(
      networkType: networkType ?? this.networkType,
      isConnected: isConnected ?? this.isConnected,
      wifiName: wifiName ?? this.wifiName,
      wifiSignalStrength: wifiSignalStrength ?? this.wifiSignalStrength,
      wifiIpAddress: wifiIpAddress ?? this.wifiIpAddress,
      bluetoothEnabled: bluetoothEnabled ?? this.bluetoothEnabled,
      bluetoothDevices: bluetoothDevices ?? this.bluetoothDevices,
    );
  }
}

class BluetoothDeviceInfo {
  final String name;
  final String id;
  final int rssi;           // signal strength dBm
  final bool isConnected;

  const BluetoothDeviceInfo({
    required this.name,
    required this.id,
    required this.rssi,
    required this.isConnected,
  });
}