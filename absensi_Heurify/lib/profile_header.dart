import 'dart:convert';
import 'dart:typed_data';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'providers/auth_bloc.dart';

class ProfileHeader extends StatefulWidget {
  const ProfileHeader({super.key});

  @override
  State<ProfileHeader> createState() => _ProfileHeaderState();
}

class _ProfileHeaderState extends State<ProfileHeader> {
  Uint8List? _photo;
  String _key = 'foto_profil';

  @override
  void initState() {
    super.initState();
    final state = context.read<AuthBloc>().state;
    if (state is AuthAuthenticated) _key = 'foto_profil_${state.response.user.id}';
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key);
    if (saved != null && mounted) setState(() => _photo = base64Decode(saved));
  }

  Future<void> _pick() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 80,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() => _photo = bytes);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, base64Encode(bytes));
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Foto tidak bisa dipakai, coba yang lain')),
      );
    }
  }

  @override
  Widget build(final BuildContext context) {
    final state = context.watch<AuthBloc>().state;
    final user = state is AuthAuthenticated ? state.response.user : null;
    final photo = _photo;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          CircleAvatar(
            radius: 48,
            backgroundImage: photo == null ? null : MemoryImage(photo),
            child: photo == null ? const Icon(Icons.person, size: 48) : null,
          ),
          TextButton.icon(
            onPressed: _pick,
            icon: const Icon(Icons.photo_camera),
            label: const Text('Ganti Foto'),
          ),
          Text(
            user?.fullName ?? '-',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          Text('ID Kerja: ${user?.employeeId ?? '-'}'),
          Text(user?.email ?? '-'),
        ],
      ),
    );
  }
}