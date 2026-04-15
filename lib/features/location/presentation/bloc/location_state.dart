part of 'location_bloc.dart';


abstract class LocationState {}

class LocationInitial extends LocationState {}
class LocationPermissionDenied extends LocationState {
  final bool isPermanent;
  LocationPermissionDenied({this.isPermanent = false});
}

class LocationLive extends LocationState {
  final LocationData data;
  LocationLive(this.data);
}

class LocationError extends LocationState {
  final String message;
  LocationError(this.message);
}