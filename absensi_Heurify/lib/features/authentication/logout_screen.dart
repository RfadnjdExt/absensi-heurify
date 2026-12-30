import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/network/dio_client.dart';
import '../../core/network/saved_accounts.dart';
import '../../providers/auth_bloc.dart';

class LogoutScreen extends StatefulWidget {
  const LogoutScreen({super.key});

  @override
  State<LogoutScreen> createState() => _LogoutScreenState();
}

class _LogoutScreenState extends State<LogoutScreen> {
  List<Map<String, dynamic>> _accounts = [];
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await SavedAccounts.all();
    if (mounted) setState(() => _accounts = list);
  }

  void _toLogin() {
    Navigator.of(context, rootNavigator: true).pushNamedAndRemoveUntil('/', (_) => false);
  }

  Future<void> _switchTo(final Map<String, dynamic> account) async {
    final bloc = context.read<AuthBloc>();
    final navigator = Navigator.of(context, rootNavigator: true);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    await DioClient.setAuthToken('${account['token']}');
    final result = bloc.stream.firstWhere(
      (final s) => s is AuthAuthenticated || s is AuthUnauthenticated,
    );
    bloc.add(const AuthCheckRequested());
    final state = await result;
    if (state is AuthAuthenticated) {
      navigator.pushNamedAndRemoveUntil('/live-team-hub', (_) => false);
    } else {
      navigator.pushNamedAndRemoveUntil('/', (_) => false);
      messenger.showSnackBar(
        const SnackBar(content: Text('Sesi akun itu tidak bisa dipakai. Silakan masuk lagi.')),
      );
    }
  }

  Future<void> _logout() async {
    final bloc = context.read<AuthBloc>();
    final user = bloc.currentUser;
    setState(() => _busy = true);
    final token = await DioClient.getAuthToken();
    if (user != null && token != null) {
      await SavedAccounts.save(
        id: user.id,
        name: user.fullName,
        employeeId: user.employeeId,
        token: token,
      );
    }
    bloc.add(const AuthLoggedOut());
    if (mounted) _toLogin();
  }

  @override
  Widget build(final BuildContext context) {
    final currentId = context.read<AuthBloc>().currentUser?.id;
    final others = _accounts.where((final a) => a['id'] != currentId).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Keluar / Ganti Akun')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          if (_busy)
            const Center(child: CircularProgressIndicator())
          else ...[
            const Text('Akun tersimpan', style: TextStyle(fontWeight: FontWeight.w700)),
            if (others.isEmpty) const Text('Belum ada akun lain.'),
            for (final a in others)
              ListTile(
                leading: const Icon(Icons.account_circle),
                title: Text('${a['name']}'),
                subtitle: Text('${a['employee_id']}'),
                onTap: () => _switchTo(a),
                trailing: IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: 'Hapus akun',
                  onPressed: () async {
                    await SavedAccounts.forget(a);
                    await _load();
                  },
                ),
              ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () {
                context.read<AuthBloc>().add(const AuthLoggedOut());
                _toLogin();
              },
              icon: const Icon(Icons.person_add),
              label: const Text('Tambah akun lain'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _logout,
              icon: const Icon(Icons.logout),
              label: const Text('Keluar dari akun ini'),
            ),
          ],
        ],
      ),
    );
  }
}
