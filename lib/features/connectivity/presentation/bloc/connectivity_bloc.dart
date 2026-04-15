import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../domain/entities/connectivity_data.dart';
import '../../domain/usecases/start_bluetooth_scan.dart';
import '../../domain/usecases/stop_bluetooth_scan.dart';
import '../../domain/usecases/stream_connectivity.dart';

part 'connectivity_event.dart';
part 'connectivity_state.dart';


class ConnectivityBloc extends Bloc<ConnectivityEvent, ConnectivityState> {
  final StreamConnectivity streamConnectivity;
  final StartBluetoothScan startBluetoothScan;
  final StopBluetoothScan stopBluetoothScan;

  StreamSubscription? _sub;

  ConnectivityBloc({
    required this.streamConnectivity,
    required this.startBluetoothScan,
    required this.stopBluetoothScan,
  }) : super(ConnectivityInitial()) {
    on<ConnectivityStreamStarted>(_onStarted);
    on<ConnectivityStreamStopped>(_onStopped);
    on<ConnectivityBluetoothScanStarted>(_onBtScanStarted);
    on<ConnectivityBluetoothScanStopped>(_onBtScanStopped);
  }

  Future<void> _onStarted(
      ConnectivityStreamStarted event,
      Emitter<ConnectivityState> emit,
      ) async {
    await emit.forEach(
      streamConnectivity(),
      onData: (data) => ConnectivityLive(data),
      onError: (_, __) => ConnectivityError('Connectivity stream failed'),
    );
  }

  Future<void> _onStopped(
      ConnectivityStreamStopped event,
      Emitter<ConnectivityState> emit,
      ) async {
    await _sub?.cancel();
    emit(ConnectivityInitial());
  }

  Future<void> _onBtScanStarted(
      ConnectivityBluetoothScanStarted event,
      Emitter<ConnectivityState> emit,
      ) async {
    final current = state;
    if (current is ConnectivityLive) {
      emit(ConnectivityLive(current.data, isScanning: true));
    }
    await startBluetoothScan();
  }

  Future<void> _onBtScanStopped(
      ConnectivityBluetoothScanStopped event,
      Emitter<ConnectivityState> emit,
      ) async {
    await stopBluetoothScan();
    final current = state;
    if (current is ConnectivityLive) {
      emit(ConnectivityLive(current.data, isScanning: false));
    }
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}