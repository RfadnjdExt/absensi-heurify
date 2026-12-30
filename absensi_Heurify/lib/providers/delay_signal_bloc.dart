import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/delay_signal_model.dart';
import '../core/network/dio_client.dart';

abstract class DelaySignalEvent extends Equatable {
  const DelaySignalEvent();

  @override
  List<Object?> get props => [];
}

class SendDelaySignalRequested extends DelaySignalEvent {
  final String employeeId;
  final String reason;
  final String escalationLevel;
  final int estimatedDelayMinutes;

  const SendDelaySignalRequested({
    required this.employeeId,
    required this.reason,
    required this.escalationLevel,
    required this.estimatedDelayMinutes,
  });

  @override
  List<Object?> get props => [employeeId, reason, escalationLevel, estimatedDelayMinutes];
}

class LoadDelaySignalHistoryRequested extends DelaySignalEvent {
  final String employeeId;
  final DateTime periodStart;
  final DateTime periodEnd;

  const LoadDelaySignalHistoryRequested({
    required this.employeeId,
    required this.periodStart,
    required this.periodEnd,
  });

  @override
  List<Object?> get props => [employeeId, periodStart, periodEnd];
}

class AcknowledgeDelaySignalRequested extends DelaySignalEvent {
  final String employeeId;
  final String signalId;

  const AcknowledgeDelaySignalRequested({
    required this.employeeId,
    required this.signalId,
  });

  @override
  List<Object?> get props => [employeeId, signalId];
}

abstract class DelaySignalState extends Equatable {
  const DelaySignalState();

  @override
  List<Object?> get props => [];
}

class DelaySignalInitial extends DelaySignalState {
  const DelaySignalInitial();
}

class DelaySignalLoading extends DelaySignalState {
  const DelaySignalLoading();
}

class DelaySignalSent extends DelaySignalState {
  final DelaySignal signal;

  const DelaySignalSent(this.signal);

  @override
  List<Object?> get props => [signal];
}

class DelaySignalHistoryLoaded extends DelaySignalState {
  final DelaySignalHistory history;

  const DelaySignalHistoryLoaded(this.history);

  @override
  List<Object?> get props => [history];
}

class DelaySignalAcknowledged extends DelaySignalState {
  const DelaySignalAcknowledged();
}

class DelaySignalError extends DelaySignalState {
  final String message;

  const DelaySignalError(this.message);

  @override
  List<Object?> get props => [message];
}

class DelaySignalBloc extends Bloc<DelaySignalEvent, DelaySignalState> {
  DelaySignalBloc() : super(const DelaySignalInitial()) {
    on<SendDelaySignalRequested>((final event, final emit) async {
      emit(const DelaySignalLoading());
      try {
        final response = await DioClient.instance.post(
          '/delay-signal/send',
          data: {
            'employee_id': event.employeeId,
            'reason': event.reason,
            'escalation_level': event.escalationLevel,
            'estimated_delay_minutes': event.estimatedDelayMinutes,
          },
        );
        if (response.statusCode == 200) {
          final signal = DelaySignal.fromJson(response.data);
          emit(DelaySignalSent(signal));
        } else {
          emit(const DelaySignalError('Gagal mengirim sinyal keterlambatan.'));
        }
      } catch (e) {
        emit(DelaySignalError('Terjadi kesalahan: $e'));
      }
    });

    on<LoadDelaySignalHistoryRequested>((final event, final emit) async {
      emit(const DelaySignalLoading());
      try {
        final response = await DioClient.instance.get(
          '/delay-signal/history?employee_id=${event.employeeId}'
          '&start=${event.periodStart.toIso8601String()}'
          '&end=${event.periodEnd.toIso8601String()}',
        );
        if (response.statusCode == 200) {
          final history = DelaySignalHistory.fromJson(response.data);
          emit(DelaySignalHistoryLoaded(history));
        } else {
          emit(const DelaySignalError('Gagal memuat riwayat sinyal.'));
        }
      } catch (e) {
        emit(DelaySignalError('Terjadi kesalahan: $e'));
      }
    });

    on<AcknowledgeDelaySignalRequested>((final event, final emit) async {
      emit(const DelaySignalLoading());
      try {
        await DioClient.instance.post(
          '/delay-signal/${event.signalId}/acknowledge',
          data: {
            'employee_id': event.employeeId,
          },
        );
        emit(const DelaySignalAcknowledged());
      } catch (e) {
        emit(DelaySignalError('Gagal mengakui sinyal: $e'));
      }
    });
  }
}
