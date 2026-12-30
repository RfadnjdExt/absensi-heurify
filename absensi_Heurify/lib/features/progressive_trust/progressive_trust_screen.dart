import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/theme.dart';
import '../../../providers/progressive_trust_bloc.dart';

class ProgressiveTrustScreen extends StatefulWidget {
  const ProgressiveTrustScreen({super.key});

  @override
  State<ProgressiveTrustScreen> createState() => _ProgressiveTrustScreenState();
}

class _ProgressiveTrustScreenState extends State<ProgressiveTrustScreen> {
  @override
  Widget build(final BuildContext context) {
    return BlocListener<ProgressiveTrustBloc, ProgressiveTrustState>(
      listener: (final context, final state) {
        if (state is ProgressiveTrustError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
              duration: const Duration(seconds: 4),
            ),
          );
        } else if (state is GraceQueueSynced) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${state.syncedCount} entri berhasil disinkronkan'),
              backgroundColor: AppColors.success,
              duration: const Duration(seconds: 4),
            ),
          );
        }
      },
      child: BlocBuilder<ProgressiveTrustBloc, ProgressiveTrustState>(
        builder: (final context, final state) {
          final isLoading = state is ProgressiveTrustLoading;
          int trustScore = 50;
          String trustLevel = 'building';
          int graceEntries = 0;
          int syncedEntries = 0;
          int pendingEntries = 0;

          if (state is ProgressiveTrustLoaded) {
            trustScore = state.trust.trustScore;
            trustLevel = state.trust.trustLevel;
            graceEntries = state.trust.graceQueueEntries;
            syncedEntries = state.trust.syncedEntries;
            pendingEntries = state.trust.pendingEntries;
          }

          Color trustColor = trustScore >= 80
              ? AppColors.success
              : trustScore >= 60
              ? AppColors.primary
              : trustScore >= 40
              ? AppColors.warning
              : AppColors.error;

          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(
              title: const Text('Progressive Trust & Grace Queue'),
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceSoft,
                      borderRadius: BorderRadius.circular(24),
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
                        Icon(Icons.verified_user, size: 64, color: trustColor),
                        const SizedBox(height: 16),
                        const Text(
                          'Progressive Trust',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Skor kepercayaan dan antrean sinkronisasi graceful',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          height: 160,
                          width: 160,
                          child: Stack(
                            children: [
                              CircularProgressIndicator(
                                value: trustScore / 100,
                                strokeWidth: 14,
                                backgroundColor: AppColors.heurifySilverSoft,
                                color: trustColor,
                              ),
                              Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '$trustScore',
                                      style: TextStyle(
                                        fontSize: 36,
                                        fontWeight: FontWeight.w700,
                                        color: trustColor,
                                      ),
                                    ),
                                    Text(
                                      trustLevel.toUpperCase(),
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: AppColors.primary.withValues(alpha: 0.3),
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    const Icon(
                                      Icons.queue,
                                      color: AppColors.primary,
                                      size: 24,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      '$graceEntries',
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    const Text(
                                      'Grace Entries',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: AppColors.success.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: AppColors.success.withValues(alpha: 0.3),
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    const Icon(
                                      Icons.cloud_sync,
                                      color: AppColors.success,
                                      size: 24,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      '$syncedEntries',
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.success,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    const Text(
                                      'Synced',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: AppColors.warning.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: AppColors.warning.withValues(alpha: 0.3),
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    const Icon(
                                      Icons.pending,
                                      color: AppColors.warning,
                                      size: 24,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      '$pendingEntries',
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.warning,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    const Text(
                                      'Pending',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          height: 50,
                          child: ElevatedButton.icon(
                            onPressed: isLoading
                                ? null
                                : () =>
                                      context.read<ProgressiveTrustBloc>().add(
                                        const LoadProgressiveTrustRequested(
                                          employeeId: '',
                                        ),
                                      ),
                            icon: const Icon(Icons.refresh),
                            label: const Text('Muat Data Kepercayaan'),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 50,
                          child: OutlinedButton.icon(
                            onPressed: isLoading
                                ? null
                                : () =>
                                      context.read<ProgressiveTrustBloc>().add(
                                        SyncGraceQueueRequested(
                                            employeeId: '',
                                            lastSyncAt: DateTime.now().subtract(
                                              const Duration(hours: 24),
                                            ),
                                            pendingEntryIds: const [],
                                          ),
                                      ),
                            icon: const Icon(Icons.sync),
                            label: const Text('Sinkronkan Antrean Grace'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.primary,
                              side: const BorderSide(color: AppColors.primary),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 50,
                          child: OutlinedButton.icon(
                            onPressed: isLoading
                                ? null
                                : () =>
                                      context.read<ProgressiveTrustBloc>().add(
                                        const LoadGraceQueueRequested(
                                          employeeId: '',
                                        ),
                                      ),
                            icon: const Icon(Icons.list),
                            label: const Text('Lihat Antrean Grace'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.primary,
                              side: const BorderSide(color: AppColors.primary),
                            ),
                          ),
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
