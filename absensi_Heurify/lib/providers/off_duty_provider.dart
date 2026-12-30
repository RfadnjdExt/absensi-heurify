import 'package:flutter_bloc/flutter_bloc.dart';
import 'off_duty_event.dart';
import 'off_duty_state.dart';

class OffDutyBloc extends Bloc<OffDutyEvent, OffDutyState> {
  OffDutyBloc() : super(const OffDutyInitial()) {
    on<ToggleOffClockGuard>((final event, final emit) {
      final current = state;
      bool isActive = false;
      if (current is OffClockGuardToggled) {
        isActive = !current.isActive;
      }
      emit(OffClockGuardToggled(isActive: isActive));
    });

    on<FetchOffDutyStatus>((final event, final emit) async {
      emit(const OffDutyLoading());
      try {
        await Future.delayed(const Duration(seconds: 1));
        final now = DateTime.now();
        final isOffDuty = now.hour < 6 || now.hour >= 22;
        emit(OffDutyStatusLoaded(
          isOffDuty: isOffDuty,
          boundaryMessage: isOffDuty
              ? 'Anda di luar jam kerja. Batas non-aktifasi aktif.'
              : 'Dalam jam kerja. Batas non-aktifasi tidak aktif.',
        ));
      } catch (e) {
        emit(OffDutyError(message: e.toString()));
      }
    });
  }
}