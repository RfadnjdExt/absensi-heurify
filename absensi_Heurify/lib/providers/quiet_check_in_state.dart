import 'package:equatable/equatable.dart';

abstract class QuietCheckInState extends Equatable {
  const QuietCheckInState();

  @override
  List<Object?> get props => [];
}

class QuietCheckInInitial extends QuietCheckInState {
  const QuietCheckInInitial();
}

class QuietCheckInLoading extends QuietCheckInState {
  const QuietCheckInLoading();
}

class QuietCheckInSent extends QuietCheckInState {
  final String buddyId;

  const QuietCheckInSent({required this.buddyId});

  @override
  List<Object?> get props => [buddyId];
}

class BuddyStatusLoaded extends QuietCheckInState {
  final String buddyId;
  final String status;

  const BuddyStatusLoaded({required this.buddyId, required this.status});

  @override
  List<Object?> get props => [buddyId, status];
}

class QuietCheckInError extends QuietCheckInState {
  final String message;

  const QuietCheckInError({required this.message});

  @override
  List<Object?> get props => [message];
}