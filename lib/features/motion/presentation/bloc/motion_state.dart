part of 'motion_bloc.dart';

@immutable
sealed class MotionState {}

final class MotionInitial extends MotionState {}
final class MotionLoading extends MotionState{}
class MotionLive extends MotionState{
  final MotionData data;
  MotionLive(this.data);
}

class MotionUnavailable extends MotionState{}