part of 'environment_bloc.dart';


abstract class EnvironmentState {}

class EnvironmentInitial extends EnvironmentState {}
class EnvironmentUnavailable extends EnvironmentState {}

class EnvironmentLive extends EnvironmentState {
  final EnvironmentData data;
  EnvironmentLive(this.data);
}