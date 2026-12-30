import 'package:equatable/equatable.dart';

abstract class SchedulingState extends Equatable {
  const SchedulingState();

  @override
  List<Object?> get props => [];
}

class SchedulingInitial extends SchedulingState {
  const SchedulingInitial();
}

class SchedulingLoading extends SchedulingState {
  const SchedulingLoading();
}

class ShiftSwapOffersLoaded extends SchedulingState {
  final List<dynamic> offers;

  const ShiftSwapOffersLoaded({required this.offers});

  @override
  List<Object?> get props => [offers];
}

class OvertimeBalanceLoaded extends SchedulingState {
  final double overtimeHours;
  final double timeOffHours;

  const OvertimeBalanceLoaded({required this.overtimeHours, required this.timeOffHours});

  @override
  List<Object?> get props => [overtimeHours, timeOffHours];
}

class CognitiveLoadWarningLoaded extends SchedulingState {
  final int meetingCount;
  final bool isOverloaded;

  const CognitiveLoadWarningLoaded({required this.meetingCount, required this.isOverloaded});

  @override
  List<Object?> get props => [meetingCount, isOverloaded];
}

class SchedulingError extends SchedulingState {
  final String message;

  const SchedulingError({required this.message});

  @override
  List<Object?> get props => [message];
}