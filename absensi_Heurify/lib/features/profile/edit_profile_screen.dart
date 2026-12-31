import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/network/dio_client.dart';
import 'profile_store.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key, required this.profile});

  final Profile profile;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final _phone = TextEditingController(text: widget.profile.phone);
  late final _address = TextEditingController(text: widget.profile.address);
  Uint8List? _newPhoto;
  String _newPhotoName = 'foto.jpg';
  bool _busy = false;

  @override
  void dispose() {
    _phone.dispose();
    _address.dispose();
    super.dispose();
  }

  void _say(final String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<void> _pick() async {
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 80,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() {
        _newPhoto = bytes;
        if (file.name.isNotEmpty) _newPhotoName = file.name;
      });
    } catch (_) {
      if (mounted) _say('Foto tidak bisa dipakai, coba yang lain.');
    }
  }

  Future<void> _save() async {
    setState(() => _busy = true);
    try {
      final photo = _newPhoto;
      final response = await DioClient.instance.post(
        '/profile',
        data: FormData.fromMap({
          'phone': _phone.text.trim(),
          'address': _address.text.trim(),
          if (photo != null)
            'photo': MultipartFile.fromBytes(photo, filename: _newPhotoName),
        }),
      );
      ProfileStore.save(widget.profile.userId, response.data as Map);
      if (mounted) Navigator.of(context).pop();
    } on DioException catch (e) {
      if (!mounted) return;
      final body = e.response?.data;
      _say(body is Map && body['message'] != null
          ? body['message'].toString()
          : 'Profil gagal disimpan.');
      setState(() => _busy = false);
    }
  }

  @override
  Widget build(final BuildContext context) {
    final photo = _newPhoto ?? widget.profile.photo;

    return Scaffold(
      appBar: AppBar(title: const Text('Ubah Profil')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: CircleAvatar(
              radius: 56,
              backgroundImage: photo == null ? null : MemoryImage(photo),
              child: photo == null ? const Icon(Icons.person, size: 56) : null,
            ),
          ),
          TextButton.icon(
            onPressed: _busy ? null : _pick,
            icon: const Icon(Icons.photo_camera),
            label: const Text('Unggah Foto Formal'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _phone,
            enabled: !_busy,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'No. Telepon', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _address,
            enabled: !_busy,
            maxLength: 255,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Alamat', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _busy ? null : _save,
            child: Text(_busy ? 'Menyimpan...' : 'Simpan'),
          ),
        ],
      ),
    );
  }
}
