import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/schedule_model.dart';
import '../core/network/dio_client.dart';

abstract class SchedulingEvent extends Equatable {
  const SchedulingEvent();

  @override
  List<Object?> get props => [];
}

class LoadShiftSwapsRequested extends SchedulingEvent {
  const LoadShiftSwapsRequested();
}

class CreateShiftSwapRequested extends SchedulingEvent {
  final String employeeId;
  final String toEmployeeId;
  final String shiftDate;
  final String fromShift;
  final String toShift;
  final String reason;

  const CreateShiftSwapRequested({
    required this.employeeId,
    required this.toEmployeeId,
    required this.shiftDate,
    required this.fromShift,
    required this.toShift,
    required this.reason,
  });

  @override
  List<Object?> get props => [employeeId, toEmployeeId, shiftDate, fromShift, toShift, reason];
}

class LoadBalanceSimulationRequested extends SchedulingEvent {
  final String employeeId;

  const LoadBalanceSimulationRequested({required this.employeeId});

  @override
  List<Object?> get props => [employeeId];
}

class LoadCognitiveLoadWarningsRequested extends SchedulingEvent {
  const LoadCognitiveLoadWarningsRequested();
}

abstract class SchedulingState extends Equatable {
  const SchedulingState();

  @override
  List<Object?> get props => [];
}

class SchedulingInitial extends SchedulingState {
  const SchedulingInitial();
}

class SchedulingLoading extends SchedulingState {
  const SchedulingLoading();
}

class ShiftSwapsLoaded extends SchedulingState {
  final List<ShiftSwapRequest> swaps;

  const ShiftSwapsLoaded(this.swaps);

  @override
  List<Object?> get props => [swaps];
}

class ShiftSwapCreated extends SchedulingState {
  const ShiftSwapCreated();
}

class BalanceSimulationLoaded extends SchedulingState {
  final BalanceSimulation simulation;

  const BalanceSimulationLoaded(this.simulation);

  @override
  List<Object?> get props => [simulation];
}

class CognitiveLoadWarningsLoaded extends SchedulingState {
  final List<CognitiveLoadWarning> warnings;

  const CognitiveLoadWarningsLoaded(this.warnings);

  @override
  List<Object?> get props => [warnings];
}

class SchedulingError extends SchedulingState {
  final String message;

  const SchedulingError(this.message);

  @override
  List<Object?> get props => [message];
}

class SchedulingBloc extends Bloc<SchedulingEvent, SchedulingState> {
  SchedulingBloc() : super(const SchedulingInitial()) {
    on<LoadShiftSwapsRequested>((final event, final emit) async {
      emit(const SchedulingLoading());
      try {
        final response = await DioClient.instance.get(
          '/schedule/shift-swap',
        );
        if (response.statusCode == 200) {
          final List<dynamic> list = response.data['swaps'] ?? [];
          final swaps = list
              .map((final e) => ShiftSwapRequest.fromJson(e as Map<String, dynamic>))
              .toList();
          emit(ShiftSwapsLoaded(swaps));
        } else {
          emit(const SchedulingError('Gagal memuat shift swap.'));
        }
      } catch (e) {
        emit(SchedulingError('Terjadi kesalahan: $e'));
      }
    });

    on<CreateShiftSwapRequested>((final event, final emit) async {
      emit(const SchedulingLoading());
      try {
        await DioClient.instance.post(
          '/schedule/shift-swap',
          data: {
            'employee_id': event.employeeId,
            'to_employee_id': event.toEmployeeId,
            'shift_date': event.shiftDate,
            'from_shift': event.fromShift,
            'to_shift': event.toShift,
            'reason': event.reason,
          },
        );
        emit(const ShiftSwapCreated());
      } catch (e) {
        emit(SchedulingError('Gagal membuat permintaan shift swap: $e'));
      }
    });

    on<LoadBalanceSimulationRequested>((final event, final emit) async {
      emit(const SchedulingLoading());
      try {
        final response = await DioClient.instance.get(
          '/schedule/overtime-balance?employee_id=${event.employeeId}',
        );
        if (response.statusCode == 200) {
          final simulation = BalanceSimulation.fromJson(response.data);
          emit(BalanceSimulationLoaded(simulation));
        } else {
          emit(const SchedulingError('Gagal memuat simulasi saldo.'));
        }
      } catch (e) {
        emit(SchedulingError('Terjadi kesalahan: $e'));
      }
    });

    on<LoadCognitiveLoadWarningsRequested>((final event, final emit) async {
      emit(const SchedulingLoading());
      try {
        final response = await DioClient.instance.get(
          '/schedule/cognitive-load',
        );
        if (response.statusCode == 200) {
          final List<dynamic> list = response.data['warnings'] ?? [];
          final warnings = list
              .map((final e) => CognitiveLoadWarning.fromJson(e as Map<String, dynamic>))
              .toList();
          emit(CognitiveLoadWarningsLoaded(warnings));
        } else {
          emit(const SchedulingError('Gagal memuat peringatan beban kognitif.'));
        }
      } catch (e) {
        emit(SchedulingError('Terjadi kesalahan: $e'));
      }
    });
  }
}
