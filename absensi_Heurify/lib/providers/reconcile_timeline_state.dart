import 'package:equatable/equatable.dart';

abstract class ReconcileTimelineState extends Equatable {
  const ReconcileTimelineState();

  @override
  List<Object?> get props => [];
}

class ReconcileTimelineInitial extends ReconcileTimelineState {
  const ReconcileTimelineInitial();
}

class ReconcileTimelineLoading extends ReconcileTimelineState {
  const ReconcileTimelineLoading();
}

class ReconcileTimelineLoaded extends ReconcileTimelineState {
  final List<dynamic> entries;

  const ReconcileTimelineLoaded({required this.entries});

  @override
  List<Object?> get props => [entries];
}

class ReconcileTriggered extends ReconcileTimelineState {
  final bool success;

  const ReconcileTriggered({required this.success});

  @override
  List<Object?> get props => [success];
}

class ReconcileTimelineError extends ReconcileTimelineState {
  final String message;

  const ReconcileTimelineError({required this.message});

  @override
  List<Object?> get props => [message];
}