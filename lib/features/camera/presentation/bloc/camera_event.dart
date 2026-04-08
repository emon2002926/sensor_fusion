part of 'camera_bloc.dart';

abstract class CameraEvent {
  final bool useFrontCamera;
  CameraEvent({this.useFrontCamera = false});
}
class CameraDisposed extends CameraEvent{}
class CameraFlashToggled extends CameraEvent{}
class CameraInitialized extends CameraEvent{}
class CameraSwitched extends CameraEvent {}

class CameraZoomChanged extends CameraEvent{
  final double zoom;
  CameraZoomChanged(this.zoom);
}
class CameraPhotoTaken extends CameraEvent{}
class CameraRecordingStarted extends CameraEvent{}
class CameraRecordingStopped extends CameraEvent{}
// class CameraToggled extends CameraEvent{}