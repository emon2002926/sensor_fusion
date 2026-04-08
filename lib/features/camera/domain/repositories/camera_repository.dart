import 'package:camera/camera.dart';

abstract class CameraRepository {
  Future<void> initializeCamera({bool useFrontCamera = false});
  Future<void> disposeCamera();
  Future<void> toggleFlash();
  Future<void> toggleCamera();
  Future<void> setZoom(double zoom);
  Future<String?> takePicture();
  Future<void> startVideoRecording();
  Future<String?> stopVideoRecording();
  CameraController? get controller;
  double get minZoom;
  double get maxZoom;
}