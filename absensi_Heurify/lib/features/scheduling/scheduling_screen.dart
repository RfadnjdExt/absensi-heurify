import 'package:material_ui/material_ui.dart';

import '../../core/network/dio_client.dart';
import '../../core/theme/theme.dart';
import '../../core/ui/form_helpers.dart';
import 'shift_change_form.dart';
import 'time_off_form.dart';

class SchedulingScreen extends StatefulWidget {
  const SchedulingScreen({super.key});

  @override
  State<SchedulingScreen> createState() => _SchedulingScreenState();
}

class _SchedulingScreenState extends State<SchedulingScreen> {
  List<Map<String, dynamic>> _leaves = [];
  List<Map<String, dynamic>> _shifts = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final leaves = await DioClient.instance.get('/time-off');
      final shifts = await DioClient.instance.get('/shift-changes');
      if (!mounted) return;
      setState(() {
        _leaves = asList(asMap(leaves.data)['items']);
        _shifts = asList(asMap(shifts.data)['items']);
      });
    } catch (e) {
      if (mounted) say(context, apiError(e));
    }
  }

  Future<void> _open(final Widget page) async {
    final sent = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => page),
    );
    if (sent == true) await _load();
  }

  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Request')),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          children: [
            ElevatedButton.icon(
              onPressed: () => _open(const ShiftChangeForm()),
              icon: const Icon(Icons.swap_horiz),
              label: const Text('Work Shift Change'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => _open(const TimeOffForm()),
              icon: const Icon(Icons.event_available),
              label: const Text('Request Time Off'),
            ),
            const SizedBox(height: 24),
            Text('Pengajuan Cuti', style: Theme.of(context).textTheme.titleLarge),
            if (_leaves.isEmpty) const Text('Belum ada.'),
            for (final r in _leaves)
              Card(
                child: ListTile(
                  title: Text('${showDate(r['start_date'])} - ${showDate(r['end_date'])}'),
                  subtitle: Text('${r['reason']}'),
                  trailing: Text(statusLabels['${r['status']}'] ?? '-'),
                ),
              ),
            const SizedBox(height: 16),
            Text('Tukar Shift', style: Theme.of(context).textTheme.titleLarge),
            if (_shifts.isEmpty) const Text('Belum ada.'),
            for (final r in _shifts)
              Card(
                child: ListTile(
                  title: Text('${showDate(r['shift_date'])} dengan ${r['target_name']}'),
                  subtitle: Text('${r['reason']}'),
                  trailing: Text(statusLabels['${r['status']}'] ?? '-'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
