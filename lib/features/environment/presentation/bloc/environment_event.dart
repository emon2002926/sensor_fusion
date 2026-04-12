part of 'environment_bloc.dart';

abstract class EnvironmentEvent {}

class EnvironmentStreamStarted extends EnvironmentEvent {}
class EnvironmentStreamStopped extends EnvironmentEvent {}