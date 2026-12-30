import 'package:equatable/equatable.dart';

abstract class ReconcileTimelineEvent extends Equatable {
  const ReconcileTimelineEvent();

  @override
  List<Object?> get props => [];
}

class FetchReconcileTimeline extends ReconcileTimelineEvent {
  const FetchReconcileTimeline();
}

class TriggerReconcile extends ReconcileTimelineEvent {
  const TriggerReconcile();
}