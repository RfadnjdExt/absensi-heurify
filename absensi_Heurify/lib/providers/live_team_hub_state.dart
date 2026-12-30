import 'package:equatable/equatable.dart';

abstract class LiveTeamHubState extends Equatable {
  const LiveTeamHubState();

  @override
  List<Object?> get props => [];
}

class LiveTeamHubInitial extends LiveTeamHubState {
  const LiveTeamHubInitial();
}

class LiveTeamHubLoading extends LiveTeamHubState {
  const LiveTeamHubLoading();
}

class OverlapWindowsLoaded extends LiveTeamHubState {
  final List<dynamic> windows;

  const OverlapWindowsLoaded({required this.windows});

  @override
  List<Object?> get props => [windows];
}

class RhythmDriftLoaded extends LiveTeamHubState {
  final bool isDrifting;
  final String driftLevel;

  const RhythmDriftLoaded({required this.isDrifting, required this.driftLevel});

  @override
  List<Object?> get props => [isDrifting, driftLevel];
}

class QuietCheckInSent extends LiveTeamHubState {
  final String targetMemberId;

  const QuietCheckInSent({required this.targetMemberId});

  @override
  List<Object?> get props => [targetMemberId];
}

class FreshStartModeToggled extends LiveTeamHubState {
  final bool isActive;

  const FreshStartModeToggled({required this.isActive});

  @override
  List<Object?> get props => [isActive];
}

class LiveTeamHubError extends LiveTeamHubState {
  final String message;

  const LiveTeamHubError({required this.message});

  @override
  List<Object?> get props => [message];
}