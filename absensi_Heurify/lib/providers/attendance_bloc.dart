import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/attendance_model.dart';
import '../core/network/dio_client.dart';
import '../core/platform/method_channel.dart';

abstract class AttendanceEvent extends Equatable {
  const AttendanceEvent();

  @override
  List<Object?> get props => [];
}

class ClockInRequested extends AttendanceEvent {
  final double latitude;
  final double longitude;

  const ClockInRequested({required this.latitude, required this.longitude});

  @override
  List<Object?> get props => [latitude, longitude];
}

class MidDayPivotRequested extends AttendanceEvent {
  final double latitude;
  final double longitude;

  const MidDayPivotRequested({required this.latitude, required this.longitude});

  @override
  List<Object?> get props => [latitude, longitude];
}

class QuietEscalationRequested extends AttendanceEvent {
  final String employeeId;
  final String reason;
  final String escalationLevel;

  const QuietEscalationRequested({
    required this.employeeId,
    required this.reason,
    this.escalationLevel = 'light',
  });

  @override
  List<Object?> get props => [employeeId, reason, escalationLevel];
}

class AttendanceRefreshRequested extends AttendanceEvent {
  const AttendanceRefreshRequested();
}

abstract class AttendanceState extends Equatable {
  const AttendanceState();

  @override
  List<Object?> get props => [];
}

class AttendanceInitial extends AttendanceState {
  const AttendanceInitial();
}

class AttendanceLoading extends AttendanceState {
  const AttendanceLoading();
}

class AttendanceClockedIn extends AttendanceState {
  final MomentValidationResponse validation;

  const AttendanceClockedIn(this.validation);

  @override
  List<Object?> get props => [validation];
}

class AttendancePivoted extends AttendanceState {
  final MomentValidationResponse validation;

  const AttendancePivoted(this.validation);

  @override
  List<Object?> get props => [validation];
}

class AttendanceEscalated extends AttendanceState {
  const AttendanceEscalated();
}

class AttendanceError extends AttendanceState {
  final String message;

  const AttendanceError(this.message);

  @override
  List<Object?> get props => [message];
}

class AttendanceBloc extends Bloc<AttendanceEvent, AttendanceState> {
  AttendanceBloc() : super(const AttendanceInitial()) {
    on<ClockInRequested>((final event, final emit) async {
      emit(const AttendanceLoading());
      try {
        final result = await MethodChannelBridge.validateMoment(
          latitude: event.latitude,
          longitude: event.longitude,
          attendanceType: 'clock_in',
        );
        if (result != null && result['status'] == 'verified') {
          final validation = MomentValidationResponse.fromJson(result);
          emit(AttendanceClockedIn(validation));
        } else {
          emit(const AttendanceError('Validasi momen gagal.'));
        }
      } catch (e) {
        emit(AttendanceError('Terjadi kesalahan: $e'));
      }
    });

    on<MidDayPivotRequested>((final event, final emit) async {
      emit(const AttendanceLoading());
      try {
        final result = await MethodChannelBridge.validateMoment(
          latitude: event.latitude,
          longitude: event.longitude,
          attendanceType: 'mid_day_pivot',
        );
        if (result != null && result['status'] == 'verified') {
          final validation = MomentValidationResponse.fromJson(result);
          emit(AttendancePivoted(validation));
        } else {
          emit(const AttendanceError('Mid-Day Pivot gagal.'));
        }
      } catch (e) {
        emit(AttendanceError('Terjadi kesalahan: $e'));
      }
    });

    on<QuietEscalationRequested>((final event, final emit) async {
      emit(const AttendanceLoading());
      try {
        final request = QuietEscalationRequest(
          employeeId: event.employeeId,
          reason: event.reason,
          escalationLevel: event.escalationLevel,
          occurredAt: DateTime.now(),
        );
        await DioClient.instance.post(
          '/attendance/quiet-escalation',
          data: request.toJson(),
        );
        emit(const AttendanceEscalated());
      } catch (e) {
        emit(AttendanceError('Gagal mengirim escalation: $e'));
      }
    });

    on<AttendanceRefreshRequested>((final event, final emit) async {
      emit(const AttendanceLoading());
      try {
        emit(const AttendanceInitial());
      } catch (e) {
        emit(AttendanceError('Gagal memuat ulang: $e'));
      }
    });
  }
}
