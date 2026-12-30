import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/theme.dart';
import '../../../providers/rhythm_bloc.dart';

class RhythmStoryScreen extends StatelessWidget {
  const RhythmStoryScreen({super.key});

  @override
  Widget build(final BuildContext context) {
    return BlocListener<RhythmBloc, RhythmState>(
      listener: (final context, final state) {
        if (state is RhythmError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
              duration: const Duration(seconds: 4),
            ),
          );
        } else if (state is BackgroundSynced) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Background sync berhasil'),
              backgroundColor: AppColors.primary,
              duration: Duration(seconds: 4),
            ),
          );
        }
      },
      child: BlocBuilder<RhythmBloc, RhythmState>(
        builder: (final context, final state) {
          final isLoading = state is RhythmLoading;

          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(title: const Text('Rhythm Story')),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceSoft,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.heurifySilver.withValues(alpha: 0.2),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.auto_stories,
                          size: 48,
                          color: AppColors.primary,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Rhythm Story',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Rekap ritme harian dan pemulihan siklus kerja',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        if (state is RhythmStoryLoaded) ...[
                          Text(
                            'Consistency: ${(state.story.rhythmConsistencyScore * 100).toStringAsFixed(0)}%',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                          Text(
                            'Recovery: ${(state.story.recoveryScore * 100).toStringAsFixed(0)}%',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: isLoading
                              ? null
                              : () => context.read<RhythmBloc>().add(
                                  LoadRhythmStoryRequested(
                                    employeeId: '',
                                    cycleStartDate: DateTime.now().subtract(
                                      const Duration(days: 7),
                                    ),
                                    cycleEndDate: DateTime.now(),
                                  ),
                                ),
                          icon: const Icon(Icons.auto_stories),
                          label: const Text('Muat Rhythm Story'),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: isLoading
                              ? null
                              : () => context.read<RhythmBloc>().add(
                                  BackgroundSyncRequested(
                                    employeeId: '',
                                    lastSyncAt: DateTime.now().subtract(
                                      const Duration(hours: 24),
                                    ),
                                    pendingEventIds: const [],
                                  ),
                                ),
                          icon: const Icon(Icons.sync),
                          label: const Text('Background Sync'),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 600.ms),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
