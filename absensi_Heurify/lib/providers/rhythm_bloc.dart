import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/rhythm_model.dart';
import '../core/network/dio_client.dart';

abstract class RhythmEvent extends Equatable {
  const RhythmEvent();

  @override
  List<Object?> get props => [];
}

class LoadRhythmStoryRequested extends RhythmEvent {
  final String employeeId;
  final DateTime cycleStartDate;
  final DateTime cycleEndDate;

  const LoadRhythmStoryRequested({
    required this.employeeId,
    required this.cycleStartDate,
    required this.cycleEndDate,
  });

  @override
  List<Object?> get props => [employeeId, cycleStartDate, cycleEndDate];
}

class LoadOffDutyBoundaryRequested extends RhythmEvent {
  final String employeeId;

  const LoadOffDutyBoundaryRequested({required this.employeeId});

  @override
  List<Object?> get props => [employeeId];
}

class LoadReconcileTimelineRequested extends RhythmEvent {
  final String employeeId;

  const LoadReconcileTimelineRequested({required this.employeeId});

  @override
  List<Object?> get props => [employeeId];
}

class BackgroundSyncRequested extends RhythmEvent {
  final String employeeId;
  final DateTime lastSyncAt;
  final List<String> pendingEventIds;

  const BackgroundSyncRequested({
    required this.employeeId,
    required this.lastSyncAt,
    required this.pendingEventIds,
  });

  @override
  List<Object?> get props => [employeeId, lastSyncAt, pendingEventIds];
}

abstract class RhythmState extends Equatable {
  const RhythmState();

  @override
  List<Object?> get props => [];
}

class RhythmInitial extends RhythmState {
  const RhythmInitial();
}

class RhythmLoading extends RhythmState {
  const RhythmLoading();
}

class RhythmStoryLoaded extends RhythmState {
  final RhythmStory story;

  const RhythmStoryLoaded(this.story);

  @override
  List<Object?> get props => [story];
}

class OffDutyBoundaryLoaded extends RhythmState {
  final OffDutyBoundary boundary;

  const OffDutyBoundaryLoaded(this.boundary);

  @override
  List<Object?> get props => [boundary];
}

class ReconcileTimelineLoaded extends RhythmState {
  final List<ReconcileEntry> entries;

  const ReconcileTimelineLoaded(this.entries);

  @override
  List<Object?> get props => [entries];
}

class BackgroundSynced extends RhythmState {
  const BackgroundSynced();
}

class RhythmError extends RhythmState {
  final String message;

  const RhythmError(this.message);

  @override
  List<Object?> get props => [message];
}

class RhythmBloc extends Bloc<RhythmEvent, RhythmState> {
  RhythmBloc() : super(const RhythmInitial()) {
    on<LoadRhythmStoryRequested>((final event, final emit) async {
      emit(const RhythmLoading());
      try {
        final response = await DioClient.instance.get(
          '/rhythm/story?employee_id=${event.employeeId}'
          '&start=${event.cycleStartDate.toIso8601String()}'
          '&end=${event.cycleEndDate.toIso8601String()}',
        );
        if (response.statusCode == 200) {
          final story = RhythmStory.fromJson(response.data);
          emit(RhythmStoryLoaded(story));
        } else {
          emit(const RhythmError('Gagal memuat Rhythm Story.'));
        }
      } catch (e) {
        emit(RhythmError('Terjadi kesalahan: $e'));
      }
    });

    on<LoadOffDutyBoundaryRequested>((final event, final emit) async {
      emit(const RhythmLoading());
      try {
        final response = await DioClient.instance.get(
          '/rhythm/off-duty?employee_id=${event.employeeId}',
        );
        if (response.statusCode == 200) {
          final boundary = OffDutyBoundary.fromJson(response.data);
          emit(OffDutyBoundaryLoaded(boundary));
        } else {
          emit(const RhythmError('Gagal memuat Off-Duty Boundary.'));
        }
      } catch (e) {
        emit(RhythmError('Terjadi kesalahan: $e'));
      }
    });

    on<LoadReconcileTimelineRequested>((final event, final emit) async {
      emit(const RhythmLoading());
      try {
        final response = await DioClient.instance.get(
          '/sync/reconcile?employee_id=${event.employeeId}',
        );
        if (response.statusCode == 200) {
          final List<dynamic> list = response.data['entries'] ?? [];
          final entries = list
              .map((final e) => ReconcileEntry.fromJson(e as Map<String, dynamic>))
              .toList();
          emit(ReconcileTimelineLoaded(entries));
        } else {
          emit(const RhythmError('Gagal memuat Reconcile Timeline.'));
        }
      } catch (e) {
        emit(RhythmError('Terjadi kesalahan: $e'));
      }
    });

    on<BackgroundSyncRequested>((final event, final emit) async {
      emit(const RhythmLoading());
      try {
        final request = BackgroundSyncRequest(
          employeeId: event.employeeId,
          lastSyncAt: event.lastSyncAt,
          pendingEventIds: event.pendingEventIds,
        );
        await DioClient.instance.post(
          '/sync/reconcile',
          data: request.toJson(),
        );
        emit(const BackgroundSynced());
      } catch (e) {
        emit(RhythmError('Gagal melakukan background sync: $e'));
      }
    });
  }
}
