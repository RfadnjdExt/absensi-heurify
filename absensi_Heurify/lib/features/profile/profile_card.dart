import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../providers/auth_bloc.dart';
import 'edit_profile_screen.dart';
import 'profile_store.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(final BuildContext context) {
    final user = context.watch<AuthBloc>().currentUser;
    if (user == null) return const SizedBox.shrink();
    ProfileStore.load(user.id);

    return ValueListenableBuilder<Profile?>(
      valueListenable: ProfileStore.profile,
      builder: (final context, final saved, _) {
        final data = saved?.userId == user.id ? saved : null;
        final photo = data?.photo;
        String filled(final String? v) => v == null || v.isEmpty ? 'Belum diisi' : v;

        Widget row(final IconData icon, final String text) => Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(text)),
                ],
              ),
            );

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 48,
                  backgroundImage: photo == null ? null : MemoryImage(photo),
                  child: photo == null ? const Icon(Icons.person, size: 48) : null,
                ),
                const SizedBox(height: 8),
                Text(
                  data?.name ?? user.fullName,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text('ID Kerja: ${user.employeeId}'),
                row(Icons.phone, filled(data?.phone)),
                row(Icons.email, data?.email ?? user.email),
                row(Icons.home, filled(data?.address)),
                TextButton.icon(
                  onPressed: data == null
                      ? () => ProfileStore.load(user.id)
                      : () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => EditProfileScreen(profile: data),
                            ),
                          ),
                  icon: Icon(data == null ? Icons.refresh : Icons.edit),
                  label: Text(data == null ? 'Muat profil' : 'Ubah Profil'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
