part of 'location_bloc.dart';

abstract class LocationEvent {}

class LocationStreamStarted extends LocationEvent {}
class LocationStreamStopped extends LocationEvent {}
class LocationPermissionRequested extends LocationEvent {}
