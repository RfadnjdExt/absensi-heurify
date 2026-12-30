import 'package:equatable/equatable.dart';

abstract class OffDutyState extends Equatable {
  const OffDutyState();

  @override
  List<Object?> get props => [];
}

class OffDutyInitial extends OffDutyState {
  const OffDutyInitial();
}

class OffDutyLoading extends OffDutyState {
  const OffDutyLoading();
}

class OffClockGuardToggled extends OffDutyState {
  final bool isActive;

  const OffClockGuardToggled({required this.isActive});

  @override
  List<Object?> get props => [isActive];
}

class OffDutyStatusLoaded extends OffDutyState {
  final bool isOffDuty;
  final String boundaryMessage;

  const OffDutyStatusLoaded({required this.isOffDuty, required this.boundaryMessage});

  @override
  List<Object?> get props => [isOffDuty, boundaryMessage];
}

class OffDutyError extends OffDutyState {
  final String message;

  const OffDutyError({required this.message});

  @override
  List<Object?> get props => [message];
}