part of 'connectivity_bloc.dart';


abstract class ConnectivityState {}

class ConnectivityInitial extends ConnectivityState {}

class ConnectivityLive extends ConnectivityState {
  final ConnectivityData data;
  final bool isScanning;
  ConnectivityLive(this.data, {this.isScanning = false});
}

class ConnectivityError extends ConnectivityState {
  final String message;
  ConnectivityError(this.message);
}