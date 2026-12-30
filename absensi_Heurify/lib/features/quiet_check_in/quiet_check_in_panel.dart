import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/location/location_service.dart';
import '../../core/theme/theme.dart';
import '../../providers/auth_bloc.dart';
import '../../providers/team_hub_bloc.dart';

const Color _lateColor = Color(0xFFDC2626);

class QuietCheckInPanel extends StatefulWidget {
  const QuietCheckInPanel({super.key});

  @override
  State<QuietCheckInPanel> createState() => _QuietCheckInPanelState();
}

class _QuietCheckInPanelState extends State<QuietCheckInPanel> {
  bool _locating = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<TeamHubBloc>().add(const LoadQuietCheckInHistoryRequested());
    });
  }

  Map<String, dynamic> _asMap(final dynamic v) =>
      v is Map ? Map<String, dynamic>.from(v) : <String, dynamic>{};


  Widget _statusBadge(final Map<String, dynamic> m) {
    final status = m['status'];
    if (status == null) return const SizedBox.shrink();
    final isLate = status == 'late';
    final color = isLate ? _lateColor : AppColors.success;
    final lateMinutes = (m['late_minutes'] as num? ?? 0).toInt();
    final label = isLate
        ? 'Terlambat${lateMinutes > 0 ? ' $lateMinutes menit' : ''}'
        : 'Tepat Waktu';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color, width: 1.2),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 12),
      ),
    );
  }

  Future<void> _send() async {
    final auth = context.read<AuthBloc>().state;
    final employeeId = auth is AuthAuthenticated ? auth.response.user.employeeId : '';
    setState(() => _locating = true);
    final gps = await LocationService.current();
    if (!mounted) return;
    setState(() => _locating = false);
    if (gps.error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${gps.error} - check-in tetap dikirim tanpa GPS. Cek izin lokasi browser.',
          ),
          backgroundColor: AppColors.warning,
          duration: const Duration(seconds: 8),
        ),
      );
    }
    context.read<TeamHubBloc>().add(
          SendQuietCheckInRequested(
            employeeId: employeeId,
            toEmployeeId: '',
            mood: 'neutral',
            message: null,
            latitude: gps.latitude,
            longitude: gps.longitude,
          ),
        );
  }

  Widget _attendanceInfo(final Map<String, dynamic> today) {
    final checkedIn = today['checked_in'] == true;
    final clockIn = _asMap(today['clock_in']);
    final isLate = today['status'] == 'late';
    final color = checkedIn
        ? (isLate ? _lateColor : AppColors.success)
        : AppColors.onSurfaceVariant;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.heurifySilver.withValues(alpha: 0.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            checkedIn
                ? (isLate ? Icons.warning_amber_rounded : Icons.check_circle)
                : Icons.schedule,
            size: 20,
            color: color,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Absensi (manual di tab Kehadiran)',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  checkedIn
                      ? 'Sudah Clock In pukul ${clockIn['time_wib'] ?? '-'} WIB'
                      : 'Belum Clock In hari ini',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurface,
                  ),
                ),
                if (checkedIn && clockIn['status'] != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: _statusBadge(clockIn),
                  )
                else
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Text(
                      'Quiet Check-In tidak mengubah absensi. Lakukan Clock In/Out sendiri di tab Kehadiran.',
                      style: TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(final BuildContext context) {
    return BlocBuilder<TeamHubBloc, TeamHubState>(
      builder: (final context, final state) {
        final isLoading = state is TeamHubLoading;
        final loaded = state is QuietCheckInHistoryLoaded ? state : null;
        final today = loaded?.today ?? const <String, dynamic>{};
        final quietToday = loaded?.quietToday ?? const <String, dynamic>{};
        final settings = loaded?.settings ?? const <String, dynamic>{};
        final quietRecords =
            loaded?.quietRecords ?? const <Map<String, dynamic>>[];
        final sent = quietToday.isNotEmpty;
        final workStart = '${settings['work_start'] ?? '08:00'}';
        final tolerance = settings['tolerance_minutes'] ?? 10;
        final deadline = '${settings['deadline'] ?? workStart}';

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.heurifyPinkSoft,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.psychology, color: AppColors.heurifyPink),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Quiet Check-In',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (sent) ...[
                    const Text(
                      'Quiet Check-In terkirim hari ini',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${quietToday['name'] ?? loaded?.name ?? ''} (${quietToday['employee_id'] ?? loaded?.employeeId ?? ''})',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Dikirim ${quietToday['date_label'] ?? ''} \u2022 ${quietToday['time_wib'] ?? '-'} WIB',
                      style: const TextStyle(color: AppColors.onSurfaceVariant),
                    ),
                    const SizedBox(height: 4),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: _statusBadge(quietToday),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Tidak perlu kirim ulang \u2014 Quiet Check-In hari ini sudah tercatat.',
                      style: TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant),
                    ),
                  ] else ...[
                    const Text(
                      'Check-in suportif untuk rekan tim. Identitas, jam check-in, dan GPS dicatat otomatis.',
                      style: TextStyle(fontSize: 13, color: AppColors.onSurfaceVariant),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Jam kantor $workStart WIB \u2022 Toleransi $tolerance menit (batas $deadline WIB)',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  _attendanceInfo(today),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 48,
                    child: ElevatedButton.icon(
                      onPressed: (isLoading || _locating || sent) ? null : _send,
                      icon: _locating
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Icon(sent ? Icons.check_circle : Icons.psychology),
                      label: Text(
                        _locating
                            ? 'Mengambil lokasi GPS...'
                            : isLoading
                                ? 'Memproses...'
                                : sent
                                    ? 'Sudah Kirim Quiet Check-In hari ini'
                                    : 'Kirim Quiet Check-In',
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Riwayat Quiet Check-In',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            if (quietRecords.isEmpty)
              Text(
                isLoading
                    ? 'Memuat riwayat...'
                    : 'Belum ada riwayat Quiet Check-In.',
                style: const TextStyle(color: AppColors.onSurfaceVariant),
              ),
            for (final r in quietRecords) _historyTile(r),
          ],
        );
      },
    );
  }

  Widget _historyTile(final Map<String, dynamic> r) {
    final isLate = r['status'] == 'late';
    final accent = isLate ? _lateColor : AppColors.success;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(
          isLate ? Icons.warning_amber_rounded : Icons.check_circle,
          color: accent,
        ),
        title: Text(
          '${r['name'] ?? ''}',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${r['date_label'] ?? ''} \u2022 ${r['time_wib'] ?? '-'} WIB',
              style: const TextStyle(fontSize: 12),
            ),
            if (r['status'] != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: _statusBadge(r),
              ),
          ],
        ),
      ),
    );
  }
}
