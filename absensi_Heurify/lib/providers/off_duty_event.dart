import 'package:equatable/equatable.dart';

abstract class OffDutyEvent extends Equatable {
  const OffDutyEvent();

  @override
  List<Object?> get props => [];
}

class ToggleOffClockGuard extends OffDutyEvent {
  const ToggleOffClockGuard();
}

class FetchOffDutyStatus extends OffDutyEvent {
  const FetchOffDutyStatus();
}