import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/location/location_service.dart';
import '../../core/network/dio_client.dart';
import '../../core/theme/theme.dart';
import '../../core/time/wib_time.dart';
import '../../providers/team_hub_bloc.dart';
import 'late_reason_screen.dart';

const Color _lateColor = Color(0xFFDC2626);

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  List<Map<String, dynamic>> _records = [];
  Map<String, dynamic> _today = {};
  Map<String, dynamic> _settings = {};
  bool _busy = true;
  bool _locating = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Map<String, dynamic> _asMap(final dynamic v) =>
      v is Map ? Map<String, dynamic>.from(v) : <String, dynamic>{};

  void _say(final String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _load() async {
    try {
      final res = await DioClient.instance.get('/attendance/history');
      final d = _asMap(res.data);
      final list = (d['records'] as List? ?? [])
          .map((final e) => _asMap(e))
          .toList();
      if (!mounted) return;
      setState(() {
        _records = list;
        _today = _asMap(d['today']);
        _settings = _asMap(d['settings']);
      });
    } catch (_) {
      _say('Riwayat tidak bisa dimuat. Cek server.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _press(final String type) async {
    setState(() {
      _busy = true;
      _locating = true;
    });
    final gps = await LocationService.current();
    if (!mounted) return;
    setState(() => _locating = false);

    var ok = false;
    var wasLate = false;
    try {
      final res = await DioClient.instance.post('/attendance/clock', data: {
        'type': type,
        'latitude': gps.latitude,
        'longitude': gps.longitude,
      });
      final body = _asMap(res.data);
      final msg =
          '${body['message'] ?? (type == 'in' ? 'Clock In tersimpan' : 'Clock Out tersimpan')}';
      _say(gps.error != null ? '$msg (${gps.error})' : msg);
      ok = true;
      wasLate = type == 'in' && _asMap(body['record'])['status'] == 'late';
    } on DioException catch (e) {
      final body = e.response?.data;
      _say(body is Map && body['message'] != null
          ? '${body['message']}'
          : 'Tidak bisa terhubung ke server.');
    } catch (e) {
      _say('Terjadi kesalahan: $e');
    }

    if (!mounted) return;
    if (ok) {
      context.read<TeamHubBloc>().add(const LoadQuietCheckInHistoryRequested());
    }
    await _load();
    if (wasLate && mounted) await _openLateForm();
  }

  Future<void> _openLateForm() async {
    final sent = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => const LateReasonScreen()),
    );
    if (sent != true || !mounted) return;
    _say('Alasan terlambat tersimpan.');
    await _load();
  }


  Widget _statusBadge(final Map<String, dynamic> m, {final bool large = false}) {
    final status = m['status'];
    if (status == null) return const SizedBox.shrink();
    final isLate = status == 'late';
    final color = isLate ? _lateColor : AppColors.success;
    final lateMinutes = (m['late_minutes'] as num? ?? 0).toInt();
    final label = isLate
        ? 'Terlambat${lateMinutes > 0 ? ' $lateMinutes menit' : ''}'
        : 'Tepat Waktu';
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: large ? 14 : 10,
        vertical: large ? 6 : 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color, width: 1.2),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w700,
          fontSize: large ? 14 : 12,
        ),
      ),
    );
  }

  @override
  Widget build(final BuildContext context) {
    final checkedIn = _today['checked_in'] == true;
    final canClockOut = _today['can_clock_out'] == true;
    final clockIn = _asMap(_today['clock_in']);
    final clockOut = _asMap(_today['clock_out']);
    final workStart = '${_settings['work_start'] ?? '08:00'}';
    final tolerance = _settings['tolerance_minutes'] ?? 10;
    final deadline = '${_settings['deadline'] ?? workStart}';
    final isLate = _today['status'] == 'late';

    return BlocListener<TeamHubBloc, TeamHubState>(
      listener: (final context, final state) {
        if (state is QuietCheckInHistoryLoaded) {
          _load();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(title: const Text('Kehadiran')),
        body: RefreshIndicator(
          onRefresh: _load,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(20),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.heurifySilver.withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (checkedIn) ...[
                      Row(
                        children: [
                          Icon(
                            isLate ? Icons.warning_amber_rounded : Icons.check_circle,
                            color: isLate ? _lateColor : AppColors.success,
                            size: 32,
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Text(
                              'Sudah Check In',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: AppColors.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '${clockIn['name'] ?? _today['name'] ?? ''} (${clockIn['employee_id'] ?? _today['employee_id'] ?? ''})',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Check In ${clockIn['date_label'] ?? ''} \u2022 ${clockIn['time_wib'] ?? '-'} WIB',
                              style: const TextStyle(color: AppColors.onSurfaceVariant),
                            ),
                          ),
                          _statusBadge(clockIn, large: true),
                        ],
                      ),
                      const SizedBox(height: 6),
                      if (isLate && clockIn['late_reason'] == null)
                        TextButton.icon(
                          onPressed: _busy ? null : _openLateForm,
                          icon: const Icon(Icons.edit_note),
                          label: const Text('Isi alasan terlambat'),
                        )
                      else if (isLate)
                        Text(
                          'Alasan terkirim: ${lateCategories[_asMap(clockIn['late_reason'])['category']] ?? '-'}',
                          style: const TextStyle(color: AppColors.onSurfaceVariant),
                        ),
                      if (clockOut.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        const Divider(),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Clock Out', style: TextStyle(fontWeight: FontWeight.w600)),
                            Text(
                              '${clockOut['time_wib'] ?? '-'} WIB',
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                      ],
                    ] else ...[
                      Text(
                        'Belum Check In',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Jam kantor $workStart WIB \u2022 Toleransi $tolerance menit (batas $deadline WIB)',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppColors.onSurfaceVariant),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Identitas, jam check-in, dan GPS dicatat otomatis.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant),
                      ),
                    ],
                    const SizedBox(height: 16),
                    if (!checkedIn)
                      ElevatedButton.icon(
                        onPressed: _busy || _locating ? null : () => _press('in'),
                        icon: _locating
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.login),
                        label: Text(
                          _busy || _locating ? 'Mengambil lokasi & memproses...' : 'Clock In / Masuk',
                        ),
                      )
                    else if (canClockOut)
                      OutlinedButton.icon(
                        onPressed: _busy || _locating ? null : () => _press('out'),
                        icon: _locating
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.logout),
                        label: Text(
                          _busy || _locating ? 'Mengambil lokasi & memproses...' : 'Clock Out / Pulang',
                        ),
                      )
                    else
                      const Text(
                        'Kamu sudah Clock Out hari ini. Tidak perlu check in ulang.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.onSurfaceVariant),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text('Riwayat Kehadiran', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              if (_records.isEmpty && !_busy) const Text('Belum ada riwayat.'),
              for (final r in _records) _recordTile(r),
            ],
          ),
        ),
      ),
    );
  }

  Widget _recordTile(final Map<String, dynamic> r) {
    final isQuiet = r['type'] == 'quiet_check_in';
    final isIn = isQuiet || r['type'] == 'in';
    final isLate = r['status'] == 'late';
    final accent = isIn ? (isLate ? _lateColor : AppColors.success) : AppColors.primary;
    final time = r['time'];
    DateTime? parsed;
    if (time != null) {
      parsed = DateTime.tryParse('$time');
    }
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(isIn ? Icons.login : Icons.logout, color: accent),
        title: Text(
          '${r['name'] ?? ''} (${r['employee_id'] ?? '-'}) \u2022 ${isQuiet ? 'Quiet Check-In' : (isIn ? 'Clock In' : 'Clock Out')}',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${r['date_label'] ?? ''}',
              style: const TextStyle(fontSize: 12),
            ),
            if (isIn)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: _statusBadge(r),
              ),
            if (r['latitude'] != null && r['longitude'] != null)
              Text(
                'GPS ${r['latitude']}, ${r['longitude']}',
                style: const TextStyle(fontSize: 12),
              ),
          ],
        ),
        trailing: parsed == null
            ? null
            : Text(
                WibTime.hm(parsed),
                style: Theme.of(context).textTheme.titleLarge,
              ),
      ),
    );
  }
}
