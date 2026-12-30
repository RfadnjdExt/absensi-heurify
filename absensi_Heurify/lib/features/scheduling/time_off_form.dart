import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/network/dio_client.dart';
import '../../core/theme/theme.dart';
import '../../core/ui/form_helpers.dart';
import '../../providers/auth_bloc.dart';

class TimeOffForm extends StatefulWidget {
  const TimeOffForm({super.key});

  @override
  State<TimeOffForm> createState() => _TimeOffFormState();
}

class _TimeOffFormState extends State<TimeOffForm> {
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _reason = TextEditingController();
  DateTime? _start;
  int _days = 1;
  PickedDocument? _letter;
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _email.text = context.read<AuthBloc>().currentUser?.email ?? '';
    _loadPhone();
  }

  Future<void> _loadPhone() async {
    try {
      final res = await DioClient.instance.get('/time-off');
      final phone = asMap(res.data)['phone'];
      if (mounted && phone != null && _phone.text.isEmpty) _phone.text = '$phone';
    } catch (_) {
    }
  }

  @override
  void dispose() {
    _phone.dispose();
    _email.dispose();
    _reason.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _start ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 1, 12, 31),
    );
    if (picked != null && mounted) setState(() => _start = picked);
  }

  Future<void> _pickLetter() async {
    try {
      final picked = await pickDocument();
      if (picked != null && mounted) setState(() => _letter = picked);
    } catch (e) {
      if (mounted) say(context, 'File tidak bisa dibuka.');
    }
  }

  Future<void> _send() async {
    if (_start == null || _letter == null || _reason.text.trim().isEmpty || _phone.text.trim().isEmpty) {
      say(context, 'Lengkapi telepon, tanggal, alasan, dan surat.');
      return;
    }
    setState(() => _sending = true);
    try {
      final res = await DioClient.instance.post(
        '/time-off',
        data: FormData.fromMap({
          'phone': _phone.text.trim(),
          'email': _email.text.trim(),
          'start_date': isoDate(_start!),
          'days': _days,
          'reason': _reason.text.trim(),
          'letter': MultipartFile.fromBytes(_letter!.bytes, filename: _letter!.name),
        }),
      );
      if (!mounted) return;
      say(context, '${asMap(res.data)['message']}');
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      say(context, apiError(e));
      setState(() => _sending = false);
    }
  }

  @override
  Widget build(final BuildContext context) {
    final user = context.read<AuthBloc>().currentUser;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Request Time Off')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('${user?.fullName ?? '-'} (${user?.employeeId ?? '-'})',
              style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          formField(_phone, 'No. telepon', keyboard: TextInputType.phone),
          formField(_email, 'Email', keyboard: TextInputType.emailAddress),
          OutlinedButton.icon(
            onPressed: _pickDate,
            icon: const Icon(Icons.event),
            label: Text(_start == null ? 'Pilih tanggal mulai' : 'Mulai ${showDate(isoDate(_start!))}'),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: _days > 1 ? () => setState(() => _days--) : null,
                icon: const Icon(Icons.remove),
              ),
              Text('$_days hari'),
              IconButton(
                onPressed: _days < 12 ? () => setState(() => _days++) : null,
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          formField(_reason, 'Alasan cuti', lines: 3),
          OutlinedButton.icon(
            onPressed: _pickLetter,
            icon: const Icon(Icons.attach_file),
            label: Text(_letter?.name ?? 'Unggah surat (PDF/PNG/JPG, maks 2 MB)'),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _sending ? null : _send,
            child: Text(_sending ? 'Mengirim...' : 'Kirim Pengajuan'),
          ),
        ],
      ),
    );
  }
}
