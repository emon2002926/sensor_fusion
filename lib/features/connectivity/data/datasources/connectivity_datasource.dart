import 'dart:async';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:network_info_plus/network_info_plus.dart';

import '../../domain/entities/connectivity_data.dart';

abstract class ConnectivityDataSource {
  Stream<ConnectivityData> streamConnectivity();
  Future<void> startBluetoothScan();
  Future<void> stopBluetoothScan();
  void dispose();
}

class ConnectivityDataSourceImpl implements ConnectivityDataSource {
  final _connectivity = Connectivity();
  final _networkInfo = NetworkInfo();
  final StreamController<ConnectivityData> _controller =
  StreamController<ConnectivityData>.broadcast();

  ConnectivityData _current = const ConnectivityData();
  StreamSubscription? _connectSub;
  StreamSubscription? _btScanSub;
  StreamSubscription? _btStateSub;

  @override
  Stream<ConnectivityData> streamConnectivity() {
    _initConnectivity();
    _initBluetooth();
    return _controller.stream;
  }

  Future<void> _initConnectivity() async {
    // Emit current state immediately
    final result = await _connectivity.checkConnectivity();
    await _handleConnectivityChange(result);

    // Then listen for changes
    _connectSub = _connectivity.onConnectivityChanged.listen(
      _handleConnectivityChange,
    );
  }

  Future<void> _handleConnectivityChange(List<ConnectivityResult> results) async {
    final result = results.isNotEmpty ? results.first : ConnectivityResult.none;

    NetworkType type;
    String wifiName = '';
    String wifiIp = '';
    int signalStrength = 0;

    switch (result) {
      case ConnectivityResult.wifi:
        type = NetworkType.wifi;
        wifiName = await _networkInfo.getWifiName() ?? '';
        wifiIp = await _networkInfo.getWifiIP() ?? '';
        // Strip quotes iOS adds to SSID
        wifiName = wifiName.replaceAll('"', '');
        break;
      case ConnectivityResult.mobile:
        type = NetworkType.mobile;
        break;
      case ConnectivityResult.ethernet:
        type = NetworkType.ethernet;
        break;
      case ConnectivityResult.none:
        type = NetworkType.none;
        break;
      default:
        type = NetworkType.unknown;
    }

    _current = _current.copyWith(
      networkType: type,
      isConnected: result != ConnectivityResult.none,
      wifiName: wifiName,
      wifiIpAddress: wifiIp,
      wifiSignalStrength: signalStrength,
    );
    _emit();
  }

  void _initBluetooth() {
    _btStateSub = FlutterBluePlus.adapterState.listen((state) {
      _current = _current.copyWith(
        bluetoothEnabled: state == BluetoothAdapterState.on,
      );
      _emit();
    });
  }

  @override
  Future<void> startBluetoothScan() async {
    if (!await FlutterBluePlus.isSupported) return;

    await FlutterBluePlus.startScan(timeout: const Duration(seconds: 10));

    _btScanSub = FlutterBluePlus.scanResults.listen((results) {
      final devices = results.map((r) => BluetoothDeviceInfo(
        name: r.device.platformName.isEmpty ? 'Unknown' : r.device.platformName,
        id: r.device.remoteId.str,
        rssi: r.rssi,
        isConnected: false,
      )).toList();

      // Sort by signal strength
      devices.sort((a, b) => b.rssi.compareTo(a.rssi));

      _current = _current.copyWith(bluetoothDevices: devices);
      _emit();
    });
  }

  @override
  Future<void> stopBluetoothScan() async {
    await FlutterBluePlus.stopScan();
    await _btScanSub?.cancel();
  }

  void _emit() {
    if (!_controller.isClosed) _controller.add(_current);
  }

  @override
  void dispose() {
    _connectSub?.cancel();
    _btScanSub?.cancel();
    _btStateSub?.cancel();
    _controller.close();
  }
}