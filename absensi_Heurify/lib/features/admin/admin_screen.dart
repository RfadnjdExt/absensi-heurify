import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/network/dio_client.dart';
import '../../core/theme/theme.dart';
import '../../core/ui/form_helpers.dart';
import '../../providers/auth_bloc.dart';
import '../attendance/late_reason_screen.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  Map<String, dynamic> _data = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final res = await DioClient.instance.get('/admin/requests');
      if (mounted) setState(() => _data = asMap(res.data));
    } catch (e) {
      if (mounted) say(context, apiError(e));
    }
  }

  Future<void> _decide(final String kind, final Object? id, final String status) async {
    try {
      final res = await DioClient.instance.post('/admin/$kind/$id/decision', data: {'status': status});
      if (mounted) say(context, '${asMap(res.data)['message']}');
    } catch (e) {
      if (mounted) say(context, apiError(e));
    }
    await _load();
  }

  Future<void> _openFile(final String kind, final Map<String, dynamic> row) async {
    try {
      final res = await DioClient.instance.get<List<int>>(
        '/admin/$kind/${row['id']}/file',
        options: Options(responseType: ResponseType.bytes),
      );
      final bytes = Uint8List.fromList(res.data ?? []);
      final path = '${row['file']}';
      if (!mounted) return;
      if (!path.toLowerCase().endsWith('.pdf')) {
        await showDialog<void>(
          context: context,
          builder: (_) => Dialog(child: InteractiveViewer(child: Image.memory(bytes))),
        );
      } else if (kIsWeb) {
        await XFile.fromData(bytes, name: 'lampiran.pdf', mimeType: 'application/pdf')
            .saveTo('lampiran.pdf');
      } else {
        say(context, 'PDF dibuka lewat versi web.');
      }
    } catch (e) {
      if (mounted) say(context, apiError(e));
    }
  }

  bool get _isChief => context.read<AuthBloc>().currentUser?.role == 'atasan';

  Widget _decisionRow(final String kind, final Map<String, dynamic> r) {
    if (!_isChief && r['status'] == 'pending') {
      return TextButton(
        onPressed: () => _decide(kind, r['id'], 'forwarded'),
        child: const Text('Teruskan ke atasan'),
      );
    }
    if (!_isChief || r['status'] != 'forwarded') {
      return Text(statusLabels['${r['status']}'] ?? '-',
          style: const TextStyle(fontWeight: FontWeight.w700));
    }
    return Row(
      children: [
        TextButton(onPressed: () => _decide(kind, r['id'], 'approved'), child: const Text('Setujui')),
        TextButton(onPressed: () => _decide(kind, r['id'], 'rejected'), child: const Text('Tolak')),
      ],
    );
  }

  Widget _card(final List<Widget> children) => Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
        ),
      );

  Widget _title(final String text) => Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 4),
        child: Text(text, style: Theme.of(context).textTheme.titleLarge),
      );

  @override
  Widget build(final BuildContext context) {
    final leaves = asList(_data['time_off']);
    final shifts = asList(_data['shift_changes']);
    final lates = asList(_data['late_reasons']);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text(_isChief ? 'Panel Atasan' : 'Panel Admin')),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          children: [
            _title('Pengajuan Cuti'),
            if (leaves.isEmpty) const Text('Belum ada.'),
            for (final r in leaves)
              _card([
                Text('${r['name']} (${r['employee_id']})', style: const TextStyle(fontWeight: FontWeight.w700)),
                Text('${showDate(r['start_date'])} - ${showDate(r['end_date'])} (${r['days']} hari)'),
                Text('${r['reason']}'),
                Text('${r['phone']} | ${r['email']}'),
                TextButton(onPressed: () => _openFile('time-off', r), child: const Text('Lihat surat')),
                _decisionRow('time-off', r),
              ]),
            _title('Tukar Shift'),
            if (shifts.isEmpty) const Text('Belum ada.'),
            for (final r in shifts)
              _card([
                Text('${r['name']} (${r['employee_id']}), ${r['phone']}, ${r['email']}'),
                Text('dengan ${r['target_name']} (${r['target_employee_id']}), ${r['target_phone']}, ${r['target_email']}'),
                Text('Shift ${showDate(r['shift_date'])}: ${r['reason']}'),
                _decisionRow('shift-changes', r),
              ]),
            if (!_isChief) _title('Alasan Terlambat'),
            if (!_isChief && lates.isEmpty) const Text('Belum ada.'),
            for (final r in lates)
              _card([
                Text('${r['name']} (${r['employee_id']})', style: const TextStyle(fontWeight: FontWeight.w700)),
                Text('${lateCategories[r['category']] ?? r['category']} pukul ${r['incident_time']}'),
                Text('${r['note']}'),
                TextButton(onPressed: () => _openFile('late-reasons', r), child: const Text('Lihat bukti')),
              ]),
          ],
        ),
      ),
    );
  }
}
