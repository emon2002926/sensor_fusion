import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../domain/entities/environment_data.dart';
import '../../domain/usecases/stream_environment_data.dart';

part 'environment_event.dart';
part 'environment_state.dart';


class EnvironmentBloc extends Bloc<EnvironmentEvent, EnvironmentState> {
  final StreamEnvironmentData streamEnvironmentData;

  EnvironmentBloc({required this.streamEnvironmentData})
      : super(EnvironmentInitial()) {
    on<EnvironmentStreamStarted>(_onStarted);
    on<EnvironmentStreamStopped>(_onStopped);
  }

  Future<void> _onStarted(
      EnvironmentStreamStarted event,
      Emitter<EnvironmentState> emit,
      ) async {
    await emit.forEach(
      streamEnvironmentData(),
      onData: (data) => EnvironmentLive(data),
      onError: (_, __) => EnvironmentUnavailable(),
    );
  }

  Future<void> _onStopped(
      EnvironmentStreamStopped event,
      Emitter<EnvironmentState> emit,
      ) async {
    emit(EnvironmentInitial());
  }
}