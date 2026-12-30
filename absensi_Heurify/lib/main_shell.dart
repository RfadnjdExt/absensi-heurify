import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/admin/admin_screen.dart';
import 'providers/auth_bloc.dart';
import 'profile_header.dart';
import 'package:material_ui/material_ui.dart';
import 'features/live_team_hub/live_team_hub_screen.dart';
import 'features/attendance/attendance_screen.dart';
import 'features/scheduling/scheduling_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  final Set<int> _opened = {0};

  static const List<Widget> _pages = [
    LiveTeamHubScreen(),
    AttendanceScreen(),
    SchedulingScreen(),
    _MoreScreen(),
  ];

  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          for (var i = 0; i < _pages.length; i++)
            _opened.contains(i) ? _pages[i] : const SizedBox.shrink(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (final i) => setState(() {
          _index = i;
          _opened.add(i);
        }),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.groups), label: 'Tim'),
          NavigationDestination(icon: Icon(Icons.fingerprint), label: 'Kehadiran'),
          NavigationDestination(icon: Icon(Icons.calendar_month), label: 'Request'),
          NavigationDestination(icon: Icon(Icons.grid_view), label: 'Lainnya'),
        ],
      ),
    );
  }
}

class _MoreScreen extends StatelessWidget {
  const _MoreScreen();

  static const Map<String, String> _menu = {
    'Off Duty': '/off-duty',
    'Keluar / Ganti Akun': '/logout',
  };

  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lainnya')),
      body: ListView(
        children: [
          const ProfileHeader(),
          const Divider(),
          if (const ['admin', 'atasan'].contains(context.watch<AuthBloc>().currentUser?.role))
            ListTile(
              title: Text(context.watch<AuthBloc>().currentUser?.role == 'atasan' ? 'Panel Atasan' : 'Panel Admin'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AdminScreen()),
              ),
            ),
          for (final item in _menu.entries)
            ListTile(
              title: Text(item.key),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed(context, item.value),
            ),
        ],
      ),
    );
  }
}