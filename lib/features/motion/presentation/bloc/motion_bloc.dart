import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:sensor_fusion/features/motion/domain/usecases/stream_motion_data.dart';

import '../../domain/entities/motion_data.dart';

part 'motion_event.dart';
part 'motion_state.dart';




class MotionBloc extends Bloc<MotionEvent, MotionState> {
  final StreamMotionData streamMotionData;
  StreamSubscription? _sub;

  MotionBloc({required this.streamMotionData}) : super(MotionInitial()) {
    on<MotionStreamStarted>(_onStarted);
    on<MotionStreamStopped>(_onStopped);
  }

  Future<void> _onStarted(
      MotionStreamStarted event,
      Emitter<MotionState> emit,
      ) async {
    await _sub?.cancel();

    await emit.forEach(
      streamMotionData(),
      onData: (data) => MotionLive(data),
      onError: (_, __) => MotionUnavailable(),
    );
  }

  Future<void> _onStopped(
      MotionStreamStopped event,
      Emitter<MotionState> emit,
      ) async {
    await _sub?.cancel();
    emit(MotionInitial());
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
