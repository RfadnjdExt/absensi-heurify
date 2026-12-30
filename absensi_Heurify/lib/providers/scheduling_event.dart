import 'package:equatable/equatable.dart';

abstract class SchedulingEvent extends Equatable {
  const SchedulingEvent();

  @override
  List<Object?> get props => [];
}

class FetchShiftSwapOffers extends SchedulingEvent {
  const FetchShiftSwapOffers();
}

class CalculateOvertimeBalance extends SchedulingEvent {
  const CalculateOvertimeBalance();
}

class CheckCognitiveLoad extends SchedulingEvent {
  const CheckCognitiveLoad();
}