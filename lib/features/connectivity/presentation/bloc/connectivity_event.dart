part of 'connectivity_bloc.dart';


abstract class ConnectivityEvent {}

class ConnectivityStreamStarted extends ConnectivityEvent {}
class ConnectivityStreamStopped extends ConnectivityEvent {}
class ConnectivityBluetoothScanStarted extends ConnectivityEvent {}
class ConnectivityBluetoothScanStopped extends ConnectivityEvent {}