import 'package:bloc/bloc.dart';
import 'package:camera/camera.dart';
import 'package:sensor_fusion/features/camera/data/models/camera_data.dart';

import '../../domain/repositories/camera_repository.dart';
import '../../domain/usecases/initialize_camera.dart';
import '../../domain/usecases/set_zoom.dart';
import '../../domain/usecases/take_picture.dart';
import '../../domain/usecases/toggle_camera.dart';
import '../../domain/usecases/toggle_flash.dart';

part 'camera_event.dart';
part 'camera_state.dart';


class CameraBloc extends Bloc<CameraEvent, CameraState> {
  final CameraRepository repository;
  final InitializeCamera initializeCamera;
  final ToggleFlash toggleFlash;
  final ToggleCamera toggleCamera;
  final SetZoom setZoom;
  final TakePicture takePicture;

  CameraBloc({
    required this.repository,
    required this.initializeCamera,
    required this.toggleFlash,
    required this.toggleCamera,
    required this.setZoom,
    required this.takePicture,
  }) : super(CameraInitial()) {
    on<CameraInitialized>(_onInitialized);
    on<CameraDisposed>(_onDisposed);
    on<CameraFlashToggled>(_onFlashToggled);
    on<CameraSwitched>(_onSwitched);
    on<CameraZoomChanged>(_onZoomChanged);
    on<CameraPhotoTaken>(_onPhotoTaken);
    on<CameraRecordingStarted>(_onRecordingStarted);
    on<CameraRecordingStopped>(_onRecordingStopped);
  }

  Future<void> _onInitialized(
      CameraInitialized event,
      Emitter<CameraState> emit,
      ) async {
    emit(CameraLoading());
    try {
      await initializeCamera(useFrontCamera: event.useFrontCamera);
      emit(CameraReady(
        controller: repository.controller!,
        data: CameraData(
          isInitialized: true,
          isFrontCamera: event.useFrontCamera,
          zoomLevel: 1.0,
          minZoom: repository.minZoom,
          maxZoom: repository.maxZoom,
          isFlashOn: false,
          isRecording: false,
        ),
      ));
    } catch (e) {
      emit(CameraError(e.toString()));
    }
  }

  Future<void> _onDisposed(
      CameraDisposed event,
      Emitter<CameraState> emit,
      ) async {
    await repository.disposeCamera();
    emit(CameraInitial());
  }

  Future<void> _onFlashToggled(
      CameraFlashToggled event,
      Emitter<CameraState> emit,
      ) async {
    if (state is! CameraReady) return;
    final current = state as CameraReady;
    await toggleFlash();
    emit(current.copyWith(
      data: current.data.copyWith(isFlashOn: !current.data.isFlashOn),
    ));
  }

  Future<void> _onSwitched(
      CameraSwitched event,
      Emitter<CameraState> emit,
      ) async {
    if (state is! CameraReady) return;
    final current = state as CameraReady;
    emit(CameraLoading());
    try {
      await toggleCamera();
      emit(CameraReady(
        controller: repository.controller!,
        data: current.data.copyWith(
          isFrontCamera: !current.data.isFrontCamera,
          isFlashOn: false,
          zoomLevel: 1.0,
          minZoom: repository.minZoom,
          maxZoom: repository.maxZoom,
        ),
      ));
    } catch (e) {
      emit(CameraError(e.toString()));
    }
  }

  Future<void> _onZoomChanged(
      CameraZoomChanged event,
      Emitter<CameraState> emit,
      ) async {
    if (state is! CameraReady) return;
    final current = state as CameraReady;
    await setZoom(event.zoom);
    emit(current.copyWith(
      data: current.data.copyWith(zoomLevel: event.zoom),
    ));
  }

  Future<void> _onPhotoTaken(
      CameraPhotoTaken event,
      Emitter<CameraState> emit,
      ) async {
    if (state is! CameraReady) return;
    final path = await takePicture();
    if (path != null) emit(CameraPhotoSuccess(path));
  }

  Future<void> _onRecordingStarted(
      CameraRecordingStarted event,
      Emitter<CameraState> emit,
      ) async {
    if (state is! CameraReady) return;
    final current = state as CameraReady;
    await repository.startVideoRecording();
    emit(current.copyWith(
      data: current.data.copyWith(isRecording: true),
    ));
  }

  Future<void> _onRecordingStopped(
      CameraRecordingStopped event,
      Emitter<CameraState> emit,
      ) async {
    if (state is! CameraReady) return;
    final current = state as CameraReady;
    await repository.stopVideoRecording();
    emit(current.copyWith(
      data: current.data.copyWith(isRecording: false),
    ));
  }
}