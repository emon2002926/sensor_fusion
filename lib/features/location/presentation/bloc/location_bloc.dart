import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../domain/entities/location_data.dart';
import '../../domain/usecases/request_location_permission.dart';
import '../../domain/usecases/stream_location.dart';

part 'location_event.dart';
part 'location_state.dart';



class LocationBloc extends Bloc<LocationEvent, LocationState> {
  final StreamLocation streamLocation;
  final RequestLocationPermission requestPermission;

  LocationBloc({
    required this.streamLocation,
    required this.requestPermission,
  }) : super(LocationInitial()) {
    on<LocationPermissionRequested>(_onPermissionRequested);
    on<LocationStreamStarted>(_onStarted);
    on<LocationStreamStopped>(_onStopped);
  }

  Future<void> _onPermissionRequested(
      LocationPermissionRequested event,
      Emitter<LocationState> emit,
      ) async {
    final status = await requestPermission();
    switch (status) {
      case LocationPermissionStatus.granted:
        add(LocationStreamStarted());
        break;
      case LocationPermissionStatus.deniedForever:
        emit(LocationPermissionDenied(isPermanent: true));
        break;
      default:
        emit(LocationPermissionDenied());
    }
  }

  Future<void> _onStarted(
      LocationStreamStarted event,
      Emitter<LocationState> emit,
      ) async {
    await emit.forEach(
      streamLocation(),
      onData: (data) => LocationLive(data),
      onError: (_, __) => LocationError('Location stream failed'),
    );
  }

  Future<void> _onStopped(
      LocationStreamStopped event,
      Emitter<LocationState> emit,
      ) async {
    emit(LocationInitial());
  }
}