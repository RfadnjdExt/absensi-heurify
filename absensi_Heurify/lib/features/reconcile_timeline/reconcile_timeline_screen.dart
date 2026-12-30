import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/theme.dart';
import '../../../providers/rhythm_bloc.dart';

class ReconcileTimelineScreen extends StatelessWidget {
  const ReconcileTimelineScreen({super.key});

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
        }
      },
      child: BlocBuilder<RhythmBloc, RhythmState>(
        builder: (final context, final state) {
          final isLoading = state is RhythmLoading;

          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(title: const Text('Reconcile Timeline')),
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
                          Icons.timeline,
                          size: 48,
                          color: AppColors.primary,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Reconcile & Context Timeline',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Sinkronisasi konteks saat koneksi kembali aktif',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        if (state is ReconcileTimelineLoaded) ...[
                          ...state.entries.map(
                            (final entry) => Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceSoft,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    entry.eventType.toUpperCase(),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    DateFormat(
                                      'HH:mm dd/MM/yyyy',
                                    ).format(entry.eventTime),
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: AppColors.onSurface,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Status: ${entry.status}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: isLoading
                              ? null
                              : () => context.read<RhythmBloc>().add(
                                  const LoadReconcileTimelineRequested(
                                    employeeId: '',
                                  ),
                                ),
                          icon: const Icon(Icons.timeline),
                          label: const Text('Muat Reconcile Timeline'),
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
