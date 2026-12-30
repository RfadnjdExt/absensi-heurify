import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/break_timer_model.dart';
import '../core/network/dio_client.dart';

abstract class BreakTimerEvent extends Equatable {
  const BreakTimerEvent();

  @override
  List<Object?> get props => [];
}

class StartBreakRequested extends BreakTimerEvent {
  final String employeeId;
  final int durationMinutes;
  final String breakType;

  const StartBreakRequested({
    required this.employeeId,
    required this.durationMinutes,
    required this.breakType,
  });

  @override
  List<Object?> get props => [employeeId, durationMinutes, breakType];
}

class EndBreakRequested extends BreakTimerEvent {
  final String employeeId;
  final String sessionId;

  const EndBreakRequested({
    required this.employeeId,
    required this.sessionId,
  });

  @override
  List<Object?> get props => [employeeId, sessionId];
}

class LoadBreakSummaryRequested extends BreakTimerEvent {
  final String employeeId;
  final DateTime date;

  const LoadBreakSummaryRequested({required this.employeeId, required this.date});

  @override
  List<Object?> get props => [employeeId, date];
}

class BreakTimerTicked extends BreakTimerEvent {
  final String sessionId;
  final int elapsedMinutes;

  const BreakTimerTicked({required this.sessionId, required this.elapsedMinutes});

  @override
  List<Object?> get props => [sessionId, elapsedMinutes];
}

abstract class BreakTimerState extends Equatable {
  const BreakTimerState();

  @override
  List<Object?> get props => [];
}

class BreakTimerInitial extends BreakTimerState {
  const BreakTimerInitial();
}

class BreakTimerLoading extends BreakTimerState {
  const BreakTimerLoading();
}

class BreakTimerActive extends BreakTimerState {
  final BreakTimerSession session;

  const BreakTimerActive(this.session);

  @override
  List<Object?> get props => [session];
}

class BreakTimerCompleted extends BreakTimerState {
  final BreakTimerSession session;

  const BreakTimerCompleted(this.session);

  @override
  List<Object?> get props => [session];
}

class BreakSummaryLoaded extends BreakTimerState {
  final BreakSummary summary;

  const BreakSummaryLoaded(this.summary);

  @override
  List<Object?> get props => [summary];
}

class BreakTimerError extends BreakTimerState {
  final String message;

  const BreakTimerError(this.message);

  @override
  List<Object?> get props => [message];
}

class BreakTimerBloc extends Bloc<BreakTimerEvent, BreakTimerState> {
  BreakTimerBloc() : super(const BreakTimerInitial()) {
    on<StartBreakRequested>((final event, final emit) async {
      emit(const BreakTimerLoading());
      try {
        final response = await DioClient.instance.post(
          '/break-timer/start',
          data: {
            'employee_id': event.employeeId,
            'duration_minutes': event.durationMinutes,
            'break_type': event.breakType,
          },
        );
        if (response.statusCode == 200) {
          final session = BreakTimerSession.fromJson(response.data);
          emit(BreakTimerActive(session));
        } else {
          emit(const BreakTimerError('Gagal memulai istirahat.'));
        }
      } catch (e) {
        emit(BreakTimerError('Terjadi kesalahan: $e'));
      }
    });

    on<EndBreakRequested>((final event, final emit) async {
      emit(const BreakTimerLoading());
      try {
        final response = await DioClient.instance.post(
          '/break-timer/end',
          data: {
            'employee_id': event.employeeId,
            'session_id': event.sessionId,
          },
        );
        if (response.statusCode == 200) {
          final session = BreakTimerSession.fromJson(response.data);
          emit(BreakTimerCompleted(session));
        } else {
          emit(const BreakTimerError('Gagal mengakhiri istirahat.'));
        }
      } catch (e) {
        emit(BreakTimerError('Terjadi kesalahan: $e'));
      }
    });

    on<LoadBreakSummaryRequested>((final event, final emit) async {
      emit(const BreakTimerLoading());
      try {
        final response = await DioClient.instance.get(
          '/break-timer/summary?employee_id=${event.employeeId}&date=${event.date.toIso8601String()}',
        );
        if (response.statusCode == 200) {
          final summary = BreakSummary.fromJson(response.data);
          emit(BreakSummaryLoaded(summary));
        } else {
          emit(const BreakTimerError('Gagal memuat ringkasan istirahat.'));
        }
      } catch (e) {
        emit(BreakTimerError('Terjadi kesalahan: $e'));
      }
    });

    on<BreakTimerTicked>((final event, final emit) {
      if (state is BreakTimerActive) {
        final current = state as BreakTimerActive;
        emit(BreakTimerActive(BreakTimerSession(
          id: current.session.id,
          employeeId: current.session.employeeId,
          startTime: current.session.startTime,
          endTime: current.session.endTime,
          durationMinutes: current.session.durationMinutes,
          elapsedMinutes: event.elapsedMinutes,
          isActive: current.session.isActive,
          breakType: current.session.breakType,
          status: event.elapsedMinutes >= current.session.durationMinutes
              ? 'completed'
              : current.session.status,
        )));
      }
    });
  }
}
