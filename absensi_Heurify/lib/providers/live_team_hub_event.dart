import 'package:equatable/equatable.dart';

abstract class LiveTeamHubEvent extends Equatable {
  const LiveTeamHubEvent();

  @override
  List<Object?> get props => [];
}

class FetchOverlapWindows extends LiveTeamHubEvent {
  const FetchOverlapWindows();
}

class FetchRhythmDrift extends LiveTeamHubEvent {
  const FetchRhythmDrift();
}

class SendQuietCheckIn extends LiveTeamHubEvent {
  final String targetMemberId;
  final String message;

  const SendQuietCheckIn({required this.targetMemberId, required this.message});

  @override
  List<Object?> get props => [targetMemberId, message];
}

class ToggleFreshStartMode extends LiveTeamHubEvent {
  const ToggleFreshStartMode();
}