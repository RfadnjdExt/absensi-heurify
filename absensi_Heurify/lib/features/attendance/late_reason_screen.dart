import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/network/dio_client.dart';
import '../../core/theme/theme.dart';
import '../../core/ui/form_helpers.dart';

const Map<String, String> lateCategories = {
  'macet': 'Macet',
  'pribadi': 'Urusan pribadi',
  'keluarga': 'Urusan keluarga',
  'kesehatan': 'Kesehatan / rumah sakit',
  'lainnya': 'Lainnya',
};

class LateReasonScreen extends StatefulWidget {
  const LateReasonScreen({super.key});

  @override
  State<LateReasonScreen> createState() => _LateReasonScreenState();
}

class _LateReasonScreenState extends State<LateReasonScreen> {
  final TextEditingController _note = TextEditingController();
  String? _category;
  TimeOfDay? _time;
  PickedDocument? _proof;
  bool _sending = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _say(final String text) {
    if (!mounted) return;
    say(context, text);
  }

  String get _timeText {
    final t = _time!;
    return '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time ?? TimeOfDay.now(),
    );
    if (picked != null && mounted) setState(() => _time = picked);
  }

  Future<void> _pickProof(final ImageSource source) async {
    try {
      final file = await ImagePicker().pickImage(
        source: source,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 70,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() => _proof = PickedDocument(file.name.isEmpty ? 'bukti.jpg' : file.name, bytes));
    } catch (_) {
      _say('Foto tidak bisa diambil. Cek izin kamera atau galeri.');
    }
  }

  Future<void> _pickFile() async {
    try {
      final picked = await pickDocument();
      if (picked != null && mounted) setState(() => _proof = picked);
    } catch (_) {
      _say('File tidak bisa dibuka.');
    }
  }

  Future<void> _send() async {
    final note = _note.text.trim();
    if (_category == null || _time == null || note.isEmpty || _proof == null) {
      _say('Lengkapi alasan, jam kejadian, keterangan, dan bukti.');
      return;
    }
    setState(() => _sending = true);
    try {
      await DioClient.instance.post(
        '/attendance/late-reason',
        data: FormData.fromMap({
          'category': _category,
          'note': note,
          'incident_time': _timeText,
          'proof': MultipartFile.fromBytes(_proof!.bytes, filename: _proof!.name),
        }),
      );
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on DioException catch (e) {
      final body = e.response?.data;
      _say(body is Map && body['message'] != null
          ? '${body['message']}'
          : 'Tidak bisa terhubung ke server.');
      if (mounted) setState(() => _sending = false);
    } catch (e) {
      _say('Terjadi kesalahan: $e');
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Alasan Terlambat')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Alasan', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final entry in lateCategories.entries)
                ChoiceChip(
                  label: Text(entry.value),
                  selected: _category == entry.key,
                  onSelected: _sending
                      ? null
                      : (_) => setState(() => _category = entry.key),
                ),
            ],
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _sending ? null : _pickTime,
            icon: const Icon(Icons.schedule),
            label: Text(_time == null ? 'Pilih jam kejadian' : 'Jam kejadian: $_timeText'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _note,
            enabled: !_sending,
            maxLength: 500,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Keterangan',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          const Text('Bukti (foto kejadian atau foto surat)',
              style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _sending ? null : () => _pickProof(ImageSource.camera),
                  icon: const Icon(Icons.photo_camera),
                  label: const Text('Kamera'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _sending ? null : () => _pickProof(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Galeri'),
                ),
              ),
            ],
          ),
          TextButton.icon(
            onPressed: _sending ? null : _pickFile,
            icon: const Icon(Icons.attach_file),
            label: const Text('Atau pilih file PDF'),
          ),
          if (_proof != null) Text('Terpilih: ${_proof!.name}'),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _sending ? null : _send,
            child: Text(_sending ? 'Mengirim...' : 'Kirim'),
          ),
        ],
      ),
    );
  }
}
