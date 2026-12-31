import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/theme.dart';
import '../../../providers/team_hub_bloc.dart';
import '../profile/profile_card.dart';
import '../quiet_check_in/quiet_check_in_panel.dart';

class LiveTeamHubScreen extends StatelessWidget {
  const LiveTeamHubScreen({super.key});

  @override
  Widget build(final BuildContext context) {
    return BlocListener<TeamHubBloc, TeamHubState>(
      listener: (final context, final state) {
        if (state is TeamHubError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
              duration: const Duration(seconds: 4),
            ),
          );
        } else if (state is QuietCheckInSent) {
          final isLate = state.status == 'late';
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: isLate
                  ? const Color(0xFFDC2626)
                  : AppColors.primary,
              duration: const Duration(seconds: 4),
            ),
          );
        } else if (state is FreshStartActivated) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Fresh Start Mode diaktifkan'),
              backgroundColor: AppColors.primary,
              duration: Duration(seconds: 4),
            ),
          );
        }
      },
      child: BlocBuilder<TeamHubBloc, TeamHubState>(
        builder: (final context, final state) {
          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(
              title: const Text('Live Team Hub'),
            ),
            body: const SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProfileCard(),
                  SizedBox(height: 16),
                  WibClock(),
                  SizedBox(height: 16),
                  QuietCheckInPanel(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class WibClock extends StatelessWidget {
  const WibClock({super.key});

  @override
  Widget build(final BuildContext context) {
    return StreamBuilder<int>(
      stream: Stream<int>.periodic(const Duration(seconds: 1), (final i) => i),
      builder: (final context, _) {
        final now = DateTime.now().toUtc().add(const Duration(hours: 7));
        String two(final int n) => n.toString().padLeft(2, '0');
        const days = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];
        const months = ['Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
          'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Text(
                '${two(now.hour)}:${two(now.minute)}:${two(now.second)}',
                style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w700, color: Colors.white),
              ),
              Text(
                '${days[now.weekday - 1]}, ${now.day} ${months[now.month - 1]} ${now.year}',
                style: const TextStyle(fontSize: 14, color: Colors.white),
              ),
              const SizedBox(height: 4),
              const Text(
                'WIB (UTC+07:00) Bangkok, Hanoi, Jakarta',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.white),
              ),
            ],
          ),
        );
      },
    );
  }
}
