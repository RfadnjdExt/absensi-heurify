import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/progressive_trust_model.dart';
import '../core/network/dio_client.dart';
import '../core/platform/method_channel.dart';

abstract class ProgressiveTrustEvent extends Equatable {
  const ProgressiveTrustEvent();

  @override
  List<Object?> get props => [];
}

class LoadProgressiveTrustRequested extends ProgressiveTrustEvent {
  final String employeeId;

  const LoadProgressiveTrustRequested({required this.employeeId});

  @override
  List<Object?> get props => [employeeId];
}

class LoadGraceQueueRequested extends ProgressiveTrustEvent {
  final String employeeId;

  const LoadGraceQueueRequested({required this.employeeId});

  @override
  List<Object?> get props => [employeeId];
}

class SyncGraceQueueRequested extends ProgressiveTrustEvent {
  final String employeeId;
  final DateTime lastSyncAt;
  final List<String> pendingEntryIds;

  const SyncGraceQueueRequested({
    required this.employeeId,
    required this.lastSyncAt,
    required this.pendingEntryIds,
  });

  @override
  List<Object?> get props => [employeeId, lastSyncAt, pendingEntryIds];
}

abstract class ProgressiveTrustState extends Equatable {
  const ProgressiveTrustState();

  @override
  List<Object?> get props => [];
}

class ProgressiveTrustInitial extends ProgressiveTrustState {
  const ProgressiveTrustInitial();
}

class ProgressiveTrustLoading extends ProgressiveTrustState {
  const ProgressiveTrustLoading();
}

class ProgressiveTrustLoaded extends ProgressiveTrustState {
  final ProgressiveTrust trust;

  const ProgressiveTrustLoaded(this.trust);

  @override
  List<Object?> get props => [trust];
}

class GraceQueueLoaded extends ProgressiveTrustState {
  final List<GraceQueueEntry> entries;

  const GraceQueueLoaded(this.entries);

  @override
  List<Object?> get props => [entries];
}

class GraceQueueSynced extends ProgressiveTrustState {
  final int syncedCount;

  const GraceQueueSynced(this.syncedCount);

  @override
  List<Object?> get props => [syncedCount];
}

class ProgressiveTrustError extends ProgressiveTrustState {
  final String message;

  const ProgressiveTrustError(this.message);

  @override
  List<Object?> get props => [message];
}

class ProgressiveTrustBloc extends Bloc<ProgressiveTrustEvent, ProgressiveTrustState> {
  ProgressiveTrustBloc() : super(const ProgressiveTrustInitial()) {
    on<LoadProgressiveTrustRequested>((final event, final emit) async {
      emit(const ProgressiveTrustLoading());
      try {
        final response = await DioClient.instance.get(
          '/progressive-trust?employee_id=${event.employeeId}',
        );
        if (response.statusCode == 200) {
          final trust = ProgressiveTrust.fromJson(response.data);
          emit(ProgressiveTrustLoaded(trust));
        } else {
          emit(const ProgressiveTrustError('Gagal memuat data kepercayaan.'));
        }
      } catch (e) {
        emit(ProgressiveTrustError('Terjadi kesalahan: $e'));
      }
    });

    on<LoadGraceQueueRequested>((final event, final emit) async {
      emit(const ProgressiveTrustLoading());
      try {
        final response = await DioClient.instance.get(
          '/grace-queue?employee_id=${event.employeeId}',
        );
        if (response.statusCode == 200) {
          final List<dynamic> list = response.data['entries'] ?? [];
          final entries = list
              .map((final e) => GraceQueueEntry.fromJson(e as Map<String, dynamic>))
              .toList();
          emit(GraceQueueLoaded(entries));
        } else {
          emit(const ProgressiveTrustError('Gagal memuat antrean grace.'));
        }
      } catch (e) {
        emit(ProgressiveTrustError('Terjadi kesalahan: $e'));
      }
    });

    on<SyncGraceQueueRequested>((final event, final emit) async {
      emit(const ProgressiveTrustLoading());
      try {
        await MethodChannelBridge.triggerBackgroundSync();
        final response = await DioClient.instance.post(
          '/progressive-trust/grace-queue/sync',
          data: {
            'employee_id': event.employeeId,
            'last_sync_at': event.lastSyncAt.toIso8601String(),
            'pending_entry_ids': event.pendingEntryIds,
          },
        );
        if (response.statusCode == 200) {
          final List<dynamic> list = response.data['synced_entries'] ?? [];
          emit(GraceQueueSynced(list.length));
        } else {
          emit(const ProgressiveTrustError('Gagal sinkronisasi antrean grace.'));
        }
      } catch (e) {
        emit(ProgressiveTrustError('Terjadi kesalahan: $e'));
      }
    });
  }
}
