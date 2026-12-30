import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/battery_thermal_model.dart';
import '../core/platform/method_channel.dart';
import '../core/network/dio_client.dart';

abstract class BatteryThermalEvent extends Equatable {
  const BatteryThermalEvent();

  @override
  List<Object?> get props => [];
}

class CheckBatteryThermalRequested extends BatteryThermalEvent {
  final String employeeId;

  const CheckBatteryThermalRequested({required this.employeeId});

  @override
  List<Object?> get props => [employeeId];
}

class LoadBatteryThermalHistoryRequested extends BatteryThermalEvent {
  final String employeeId;

  const LoadBatteryThermalHistoryRequested({required this.employeeId});

  @override
  List<Object?> get props => [employeeId];
}

class ActivatePowerSaveRequested extends BatteryThermalEvent {
  final String employeeId;

  const ActivatePowerSaveRequested({required this.employeeId});

  @override
  List<Object?> get props => [employeeId];
}

abstract class BatteryThermalState extends Equatable {
  const BatteryThermalState();

  @override
  List<Object?> get props => [];
}

class BatteryThermalInitial extends BatteryThermalState {
  const BatteryThermalInitial();
}

class BatteryThermalLoading extends BatteryThermalState {
  const BatteryThermalLoading();
}

class BatteryThermalLoaded extends BatteryThermalState {
  final BatteryThermalStatus status;

  const BatteryThermalLoaded(this.status);

  @override
  List<Object?> get props => [status];
}

class PowerSaveActivated extends BatteryThermalState {
  const PowerSaveActivated();
}

class BatteryThermalHistoryLoaded extends BatteryThermalState {
  final BatteryThermalHistory history;

  const BatteryThermalHistoryLoaded(this.history);

  @override
  List<Object?> get props => [history];
}

class BatteryThermalError extends BatteryThermalState {
  final String message;

  const BatteryThermalError(this.message);

  @override
  List<Object?> get props => [message];
}

class BatteryThermalBloc extends Bloc<BatteryThermalEvent, BatteryThermalState> {
  BatteryThermalBloc() : super(const BatteryThermalInitial()) {
    on<CheckBatteryThermalRequested>((final event, final emit) async {
      emit(const BatteryThermalLoading());
      try {
        final result = await MethodChannelBridge.getBatteryThermalStatus();
        if (result != null && result['error'] == null) {
          final status = BatteryThermalStatus(
            id: 'bt_${DateTime.now().millisecondsSinceEpoch}',
            employeeId: event.employeeId,
            batteryLevelPercent: result['battery_level_percent'] ?? 100,
            isCharging: result['is_charging'] ?? false,
            temperatureCelsius: result['temperature_celsius'] ?? 25.0,
            thermalState: result['thermal_state'] ?? 'normal',
            isPowerSaveMode: result['is_power_save_mode'] ?? false,
            checkedAt: DateTime.now(),
            recommendations: List<String>.from(
              result['recommendations'] ?? [],
            ),
          );
          emit(BatteryThermalLoaded(status));
        } else {
          emit(const BatteryThermalError('Gagal memeriksa status baterai.'));
        }
      } catch (e) {
        emit(BatteryThermalError('Terjadi kesalahan: $e'));
      }
    });

    on<ActivatePowerSaveRequested>((final event, final emit) async {
      emit(const BatteryThermalLoading());
      try {
        await DioClient.instance.post(
          '/battery-thermal/activate-power-save',
          data: {
            'employee_id': event.employeeId,
          },
        );
        emit(const PowerSaveActivated());
      } catch (e) {
        emit(BatteryThermalError('Gagal mengaktifkan hemat daya: $e'));
      }
    });

    on<LoadBatteryThermalHistoryRequested>((final event, final emit) async {
      emit(const BatteryThermalLoading());
      try {
        final response = await DioClient.instance.get(
          '/battery-thermal/history?employee_id=${event.employeeId}',
        );
        if (response.statusCode == 200) {
          final history = BatteryThermalHistory.fromJson(response.data);
          emit(BatteryThermalHistoryLoaded(history));
        } else {
          emit(const BatteryThermalError('Gagal memuat riwayat baterai.'));
        }
      } catch (e) {
        emit(BatteryThermalError('Terjadi kesalahan: $e'));
      }
    });
  }
}
