import 'package:material_ui/material_ui.dart';

import '../../core/network/dio_client.dart';
import '../../core/theme/theme.dart';
import '../../core/ui/form_helpers.dart';

class OffDutyScreen extends StatefulWidget {
  const OffDutyScreen({super.key});

  @override
  State<OffDutyScreen> createState() => _OffDutyScreenState();
}

class _OffDutyScreenState extends State<OffDutyScreen> {
  Map<String, dynamic> _data = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final res = await DioClient.instance.get('/time-off');
      if (mounted) setState(() => _data = asMap(res.data));
    } catch (e) {
      if (mounted) say(context, apiError(e));
    }
  }

  @override
  Widget build(final BuildContext context) {
    final today = '${_data['today'] ?? ''}';
    final quota = (_data['quota'] as num? ?? 12).toInt();
    final used = (_data['used'] as num? ?? 0).toInt();
    final approved = asList(_data['items'])
        .where((final r) => r['status'] == 'approved')
        .toList();
    final year = today.length >= 4 ? today.substring(0, 4) : '';
    var waiting = 0;
    for (final r in asList(_data['items'])) {
      if ((r['status'] == 'pending' || r['status'] == 'forwarded') &&
          '${r['start_date']}'.startsWith(year)) {
        waiting += (r['days'] as num? ?? 0).toInt();
      }
    }
    final active = approved.where((final r) =>
        '${r['start_date']}'.compareTo(today) <= 0 && '${r['end_date']}'.compareTo(today) >= 0);
    final ended = approved.where((final r) => '${r['end_date']}'.compareTo(today) < 0);

    Color color = Colors.grey;
    String label = 'Tidak sedang cuti';
    if (active.isNotEmpty) {
      color = AppColors.success;
      label = 'Sedang cuti sampai ${showDate(active.first['end_date'])}';
    } else if (ended.isNotEmpty || used >= quota) {
      color = const Color(0xFFDC2626);
      label = 'Masa cuti habis';
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Off Duty')),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
                ),
                const SizedBox(width: 10),
                Expanded(child: Text(label, style: Theme.of(context).textTheme.titleLarge)),
              ],
            ),
            const SizedBox(height: 8),
            Text('Sisa jatah cuti: ${quota - used - waiting} dari $quota hari'),
            if (waiting > 0) Text('$waiting hari sedang menunggu persetujuan.'),
            const SizedBox(height: 16),
            for (final r in approved)
              ListTile(
                title: Text('${showDate(r['start_date'])} - ${showDate(r['end_date'])}'),
                subtitle: Text('${r['days']} hari'),
              ),
            const Text('Ajukan cuti lewat tab Request. Muncul di sini setelah disetujui atasan.'),
          ],
        ),
      ),
    );
  }
}
