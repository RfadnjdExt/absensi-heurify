import 'package:flutter_bloc/flutter_bloc.dart';
import 'scheduling_event.dart';
import 'scheduling_state.dart';

class SchedulingBloc extends Bloc<SchedulingEvent, SchedulingState> {
  SchedulingBloc() : super(const SchedulingInitial()) {
    on<FetchShiftSwapOffers>((final event, final emit) async {
      emit(const SchedulingLoading());
      try {
        await Future.delayed(const Duration(seconds: 1));
        emit(const ShiftSwapOffersLoaded(offers: []));
      } catch (e) {
        emit(SchedulingError(message: e.toString()));
      }
    });

    on<CalculateOvertimeBalance>((final event, final emit) async {
      emit(const SchedulingLoading());
      try {
        await Future.delayed(const Duration(seconds: 1));
        emit(const OvertimeBalanceLoaded(overtimeHours: 0, timeOffHours: 0));
      } catch (e) {
        emit(SchedulingError(message: e.toString()));
      }
    });

    on<CheckCognitiveLoad>((final event, final emit) async {
      emit(const SchedulingLoading());
      try {
        await Future.delayed(const Duration(seconds: 1));
        emit(const CognitiveLoadWarningLoaded(meetingCount: 0, isOverloaded: false));
      } catch (e) {
        emit(SchedulingError(message: e.toString()));
      }
    });
  }
}