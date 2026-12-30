import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/dead_zone_model.dart';
import '../core/platform/method_channel.dart';
import '../core/network/dio_client.dart';

abstract class DeadZoneEvent extends Equatable {
  const DeadZoneEvent();

  @override
  List<Object?> get props => [];
}

class CheckSignalRequested extends DeadZoneEvent {
  final double latitude;
  final double longitude;

  const CheckSignalRequested({required this.latitude, required this.longitude});

  @override
  List<Object?> get props => [latitude, longitude];
}

class LoadSignalHistoryRequested extends DeadZoneEvent {
  final String employeeId;

  const LoadSignalHistoryRequested({required this.employeeId});

  @override
  List<Object?> get props => [employeeId];
}

abstract class DeadZoneState extends Equatable {
  const DeadZoneState();

  @override
  List<Object?> get props => [];
}

class DeadZoneInitial extends DeadZoneState {
  const DeadZoneInitial();
}

class DeadZoneLoading extends DeadZoneState {
  const DeadZoneLoading();
}

class SignalStatusLoaded extends DeadZoneState {
  final DeadZoneProfile profile;

  const SignalStatusLoaded(this.profile);

  @override
  List<Object?> get props => [profile];
}

class SignalHistoryLoaded extends DeadZoneState {
  final List<SignalHistory> history;

  const SignalHistoryLoaded(this.history);

  @override
  List<Object?> get props => [history];
}

class DeadZoneError extends DeadZoneState {
  final String message;

  const DeadZoneError(this.message);

  @override
  List<Object?> get props => [message];
}

class DeadZoneBloc extends Bloc<DeadZoneEvent, DeadZoneState> {
  DeadZoneBloc() : super(const DeadZoneInitial()) {
    on<CheckSignalRequested>((final event, final emit) async {
      emit(const DeadZoneLoading());
      try {
        final result = await MethodChannelBridge.checkSignalStatus();
        if (result != null && result['error'] == null) {
          final profile = DeadZoneProfile(
            id: 'dz_${DateTime.now().millisecondsSinceEpoch}',
            employeeId: '',
            latitude: event.latitude,
            longitude: event.longitude,
            zoneName: result['zone_name'] ?? 'Tidak diketahui',
            signalStatus: result['signal_status'] ?? 'unknown',
            signalStrengthPercent: result['signal_strength_percent'] ?? 0,
            isDeadZone: result['is_dead_zone'] ?? false,
            lastChecked: DateTime.now(),
            recommendedActions: List<String>.from(
              result['recommended_actions'] ?? [],
            ),
          );
          emit(SignalStatusLoaded(profile));
        } else {
          emit(const DeadZoneError('Gagal memeriksa status sinyal.'));
        }
      } catch (e) {
        emit(DeadZoneError('Terjadi kesalahan: $e'));
      }
    });

    on<LoadSignalHistoryRequested>((final event, final emit) async {
      emit(const DeadZoneLoading());
      try {
        final response = await DioClient.instance.get(
          '/dead-zone/history?employee_id=${event.employeeId}',
        );
        if (response.statusCode == 200) {
          final List<dynamic> list = response.data['history'] ?? [];
          final history = list
              .map((final e) => SignalHistory.fromJson(e as Map<String, dynamic>))
              .toList();
          emit(SignalHistoryLoaded(history));
        } else {
          emit(const DeadZoneError('Gagal memuat riwayat sinyal.'));
        }
      } catch (e) {
        emit(DeadZoneError('Terjadi kesalahan: $e'));
      }
    });
  }
}
