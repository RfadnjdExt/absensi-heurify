import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/team_hub_model.dart';
import '../core/network/dio_client.dart';

abstract class TeamHubEvent extends Equatable {
  const TeamHubEvent();

  @override
  List<Object?> get props => [];
}

class LoadOverlapWindowRequested extends TeamHubEvent {
  const LoadOverlapWindowRequested();
}

class LoadRhythmDriftRequested extends TeamHubEvent {
  const LoadRhythmDriftRequested();
}

class SendQuietCheckInRequested extends TeamHubEvent {
  final String employeeId;
  final String toEmployeeId;
  final String mood;
  final String? message;
  final double? latitude;
  final double? longitude;

  const SendQuietCheckInRequested({
    required this.employeeId,
    required this.toEmployeeId,
    required this.mood,
    this.message,
    this.latitude,
    this.longitude,
  });

  @override
  List<Object?> get props => [
        employeeId,
        toEmployeeId,
        mood,
        message,
        latitude,
        longitude,
      ];
}

class LoadQuietCheckInHistoryRequested extends TeamHubEvent {
  const LoadQuietCheckInHistoryRequested();
}

class LoadTeamMembersRequested extends TeamHubEvent {
  const LoadTeamMembersRequested();
}

class FreshStartRequested extends TeamHubEvent {
  const FreshStartRequested();
}

abstract class TeamHubState extends Equatable {
  const TeamHubState();

  @override
  List<Object?> get props => [];
}

class TeamHubInitial extends TeamHubState {
  const TeamHubInitial();
}

class TeamHubLoading extends TeamHubState {
  const TeamHubLoading();
}

class OverlapWindowLoaded extends TeamHubState {
  final List<OverlapWindow> windows;

  const OverlapWindowLoaded(this.windows);

  @override
  List<Object?> get props => [windows];
}

class RhythmDriftLoaded extends TeamHubState {
  final List<RhythmDrift> drifts;

  const RhythmDriftLoaded(this.drifts);

  @override
  List<Object?> get props => [drifts];
}

class QuietCheckInSent extends TeamHubState {
  final String message;
  final String? status;

  const QuietCheckInSent([
    this.message = 'Quiet Check-In terkirim',
    this.status,
  ]);

  @override
  List<Object?> get props => [message, status];
}

class QuietCheckInHistoryLoaded extends TeamHubState {
  final List<Map<String, dynamic>> records;
  final List<Map<String, dynamic>> quietRecords;
  final Map<String, dynamic> today;
  final Map<String, dynamic> quietToday;
  final Map<String, dynamic> settings;
  final String name;
  final String employeeId;
  final int loadedAt;

  QuietCheckInHistoryLoaded({
    required this.records,
    required this.quietRecords,
    required this.today,
    required this.quietToday,
    required this.settings,
    required this.name,
    required this.employeeId,
  }) : loadedAt = DateTime.now().microsecondsSinceEpoch;

  @override
  List<Object?> get props => [
        loadedAt,
        records,
        quietRecords,
        today,
        quietToday,
        settings,
        name,
        employeeId,
      ];
}

class TeamMembersLoaded extends TeamHubState {
  final List<TeamMember> members;

  const TeamMembersLoaded(this.members);

  @override
  List<Object?> get props => [members];
}

class FreshStartActivated extends TeamHubState {
  const FreshStartActivated();
}

class TeamHubError extends TeamHubState {
  final String message;

  const TeamHubError(this.message);

  @override
  List<Object?> get props => [message];
}

class TeamHubBloc extends Bloc<TeamHubEvent, TeamHubState> {
  TeamHubBloc() : super(const TeamHubInitial()) {
    on<LoadOverlapWindowRequested>((final event, final emit) async {
      emit(const TeamHubLoading());
      try {
        final response = await DioClient.instance.get(
          '/team-hub/overlap-radar',
        );
        if (response.statusCode == 200) {
          final List<dynamic> list = response.data['windows'] ?? [];
          final windows = list
              .map((final e) => OverlapWindow.fromJson(e as Map<String, dynamic>))
              .toList();
          emit(OverlapWindowLoaded(windows));
        } else {
          emit(const TeamHubError('Gagal memuat overlap window.'));
        }
      } catch (e) {
        emit(TeamHubError('Terjadi kesalahan: $e'));
      }
    });

    on<LoadRhythmDriftRequested>((final event, final emit) async {
      emit(const TeamHubLoading());
      try {
        final response = await DioClient.instance.get(
          '/team-hub/rhythm-drift',
        );
        if (response.statusCode == 200) {
          final List<dynamic> list = response.data['drifts'] ?? [];
          final drifts = list
              .map((final e) => RhythmDrift.fromJson(e as Map<String, dynamic>))
              .toList();
          emit(RhythmDriftLoaded(drifts));
        } else {
          emit(const TeamHubError('Gagal memuat rhythm drift.'));
        }
      } catch (e) {
        emit(TeamHubError('Terjadi kesalahan: $e'));
      }
    });

    on<LoadQuietCheckInHistoryRequested>((final event, final emit) async {
      emit(const TeamHubLoading());
      try {
        await _loadHistory(emit);
      } catch (e) {
        emit(TeamHubError('Gagal memuat riwayat check-in: $e'));
      }
    });

    on<SendQuietCheckInRequested>((final event, final emit) async {
      emit(const TeamHubLoading());
      try {
        final response = await DioClient.instance.post(
          '/buddy-checkin',
          data: {
            'employee_id': event.employeeId,
            'to_employee_id': event.toEmployeeId,
            'mood': event.mood,
            'message': event.message,
            'latitude': event.latitude,
            'longitude': event.longitude,
          },
        );
        final data = response.data;
        final msg = (data is Map && data['message'] != null)
            ? '${data['message']}'
            : 'Quiet Check-In terkirim';
        final record = data is Map ? data['record'] : null;
        final status = record is Map && record['status'] != null
            ? '${record['status']}'
            : null;
        emit(QuietCheckInSent(msg, status));
        try {
          await _loadHistory(emit);
        } catch (_) {
        }
      } on DioException catch (e) {
        final body = e.response?.data;
        final msg = (body is Map && body['message'] != null)
            ? '${body['message']}'
            : 'Gagal mengirim Quiet Check-In: $e';
        emit(TeamHubError(msg));
        if (e.response?.statusCode == 422) {
          try {
            await _loadHistory(emit);
          } catch (_) {}
        }
      } catch (e) {
        emit(TeamHubError('Gagal mengirim Quiet Check-In: $e'));
      }
    });

    on<LoadTeamMembersRequested>((final event, final emit) async {
      emit(const TeamHubLoading());
      try {
        final response = await DioClient.instance.get(
          '/team-hub/members',
        );
        if (response.statusCode == 200) {
          final List<dynamic> list = response.data['members'] ?? [];
          final members = list
              .map((final e) => TeamMember.fromJson(e as Map<String, dynamic>))
              .toList();
          emit(TeamMembersLoaded(members));
        } else {
          emit(const TeamHubError('Gagal memuat anggota tim.'));
        }
      } catch (e) {
        emit(TeamHubError('Terjadi kesalahan: $e'));
      }
    });

    on<FreshStartRequested>((final event, final emit) async {
      emit(const TeamHubLoading());
      try {
        await DioClient.instance.post(
          '/team-hub/fresh-start',
        );
        emit(const FreshStartActivated());
      } catch (e) {
        emit(TeamHubError('Gagal mengaktifkan Fresh Start: $e'));
      }
    });
  }

  Map<String, dynamic> _asMap(final dynamic v) =>
      v is Map ? Map<String, dynamic>.from(v) : <String, dynamic>{};

  List<Map<String, dynamic>> _asMapList(final dynamic v) => (v as List? ?? [])
      .map((final e) => _asMap(e))
      .toList();

  Future<void> _loadHistory(final Emitter<TeamHubState> emit) async {
    final res = await DioClient.instance.get('/quiet-check-in/history');
    if (res.statusCode == 200 && res.data is Map) {
      final d = _asMap(res.data);
      emit(QuietCheckInHistoryLoaded(
        records: _asMapList(d['records']),
        quietRecords: _asMapList(d['quiet_records']),
        today: _asMap(d['today']),
        quietToday: _asMap(d['quiet_check_in_today']),
        settings: _asMap(d['settings']),
        name: '${d['name'] ?? ''}',
        employeeId: '${d['employee_id'] ?? ''}',
      ));
    } else {
      emit(const TeamHubError('Gagal memuat riwayat check-in.'));
    }
  }
}
