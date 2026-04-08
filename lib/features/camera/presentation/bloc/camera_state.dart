part of 'camera_bloc.dart';

abstract class CameraState {}
class CameraInitial extends CameraState {}
class CameraLoading extends CameraState {}
class CameraReady extends CameraState {
  final CameraController controller;
  final CameraData data;
  CameraReady({required this.controller, required this.data});

  CameraReady copyWith({CameraController? controller , CameraData? data}){
    return CameraReady(controller: controller?? this.controller, data: data??this.data);

  }

}
class CameraPhotoSuccess extends CameraState{
  final String path;
  CameraPhotoSuccess(this.path);
}
class CameraError extends CameraState{
  final String message;
  CameraError(this.message);
}
