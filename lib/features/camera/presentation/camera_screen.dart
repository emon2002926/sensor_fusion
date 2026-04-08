import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/camera_bloc.dart';

import 'widgets/camera_viewfinder_widget.dart';
import 'widgets/camera_controls_widget.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CameraBloc>().add(CameraInitialized());
  }

  @override
  void dispose() {
    context.read<CameraBloc>().add(CameraDisposed());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocConsumer<CameraBloc, CameraState>(
        listener: (context, state) {
          if (state is CameraPhotoSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Photo saved: ${state.path}'),
                backgroundColor: Colors.green,
              ),
            );
          }
          if (state is CameraError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is CameraLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }

          if (state is CameraError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.camera_alt_outlined,
                      color: Colors.white54, size: 48),
                  const SizedBox(height: 12),
                  Text(
                    state.message,
                    style: const TextStyle(color: Colors.white54),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          if (state is CameraReady) {
            return Column(
              children: [
                Expanded(
                  child: CameraViewfinderWidget(
                    controller: state.controller,
                    zoomLevel: state.data.zoomLevel,
                    minZoom: state.data.minZoom,
                    maxZoom: state.data.maxZoom,
                    onZoomChanged: (zoom) => context
                        .read<CameraBloc>()
                        .add(CameraZoomChanged(zoom)),
                  ),
                ),
                CameraControlsWidget(
                  isFlashOn: state.data.isFlashOn,
                  isFrontCamera: state.data.isFrontCamera,
                  isRecording: state.data.isRecording,
                  onFlashToggle: () =>
                      context.read<CameraBloc>().add(CameraFlashToggled()),
                  onCameraSwitch: () =>
                      context.read<CameraBloc>().add(CameraSwitched()),
                  onCapture: () =>
                      context.read<CameraBloc>().add(CameraPhotoTaken()),
                  onRecordToggle: () {
                    if (state.data.isRecording) {
                      context.read<CameraBloc>().add(CameraRecordingStopped());
                    } else {
                      context.read<CameraBloc>().add(CameraRecordingStarted());
                    }
                  },
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}