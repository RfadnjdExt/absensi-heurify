import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/network/dio_client.dart';
import '../../core/theme/theme.dart';
import '../../core/ui/form_helpers.dart';
import '../../providers/auth_bloc.dart';

class ShiftChangeForm extends StatefulWidget {
  const ShiftChangeForm({super.key});

  @override
  State<ShiftChangeForm> createState() => _ShiftChangeFormState();
}

class _ShiftChangeFormState extends State<ShiftChangeForm> {
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _targetPhone = TextEditingController();
  final _targetEmail = TextEditingController();
  final _reason = TextEditingController();
  List<Map<String, dynamic>> _employees = [];
  int? _targetId;
  DateTime? _date;
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _email.text = context.read<AuthBloc>().currentUser?.email ?? '';
    _load();
  }

  Future<void> _load() async {
    try {
      final employees = await DioClient.instance.get('/employees');
      final mine = await DioClient.instance.get('/shift-changes');
      if (!mounted) return;
      final phone = asMap(mine.data)['phone'];
      if (phone != null && _phone.text.isEmpty) _phone.text = '$phone';
      setState(() => _employees = asList(asMap(employees.data)['employees']));
    } catch (e) {
      if (mounted) say(context, apiError(e));
    }
  }

  @override
  void dispose() {
    _phone.dispose();
    _email.dispose();
    _targetPhone.dispose();
    _targetEmail.dispose();
    _reason.dispose();
    super.dispose();
  }

  void _choose(final int? id) {
    if (id == null) return;
    if (id != _targetId) {
      _targetPhone.clear();
      _targetEmail.clear();
    }
    setState(() => _targetId = id);
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 1, 12, 31),
    );
    if (picked != null && mounted) setState(() => _date = picked);
  }

  Future<void> _send() async {
    if (_targetId == null || _date == null || _reason.text.trim().isEmpty) {
      say(context, 'Pilih rekan, tanggal shift, dan isi alasan.');
      return;
    }
    setState(() => _sending = true);
    try {
      final res = await DioClient.instance.post('/shift-changes', data: {
        'phone': _phone.text.trim(),
        'email': _email.text.trim(),
        'target_user_id': _targetId,
        'target_phone': _targetPhone.text.trim(),
        'target_email': _targetEmail.text.trim(),
        'shift_date': isoDate(_date!),
        'reason': _reason.text.trim(),
      });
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
      appBar: AppBar(title: const Text('Work Shift Change')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Yang mengajukan', style: TextStyle(fontWeight: FontWeight.w700)),
          Text('${user?.fullName ?? '-'} (${user?.employeeId ?? '-'})'),
          const SizedBox(height: 12),
          formField(_phone, 'No. telepon', keyboard: TextInputType.phone),
          formField(_email, 'Email', keyboard: TextInputType.emailAddress),
          const Text('Ditukar dengan', style: TextStyle(fontWeight: FontWeight.w700)),
          DropdownButton<int>(
            isExpanded: true,
            value: _targetId,
            hint: const Text('Pilih karyawan'),
            items: [
              for (final e in _employees)
                DropdownMenuItem<int>(
                  value: e['id'] as int,
                  child: Text('${e['name']} (${e['employee_id']})'),
                ),
            ],
            onChanged: _choose,
          ),
          const SizedBox(height: 12),
          formField(_targetPhone, 'No. telepon rekan', keyboard: TextInputType.phone),
          formField(_targetEmail, 'Email rekan', keyboard: TextInputType.emailAddress),
          OutlinedButton.icon(
            onPressed: _pickDate,
            icon: const Icon(Icons.event),
            label: Text(_date == null ? 'Pilih tanggal shift' : 'Shift ${showDate(isoDate(_date!))}'),
          ),
          const SizedBox(height: 12),
          formField(_reason, 'Alasan', lines: 3),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _sending ? null : _send,
            child: Text(_sending ? 'Mengirim...' : 'Kirim Pengajuan'),
          ),
        ],
      ),
    );
  }
}
