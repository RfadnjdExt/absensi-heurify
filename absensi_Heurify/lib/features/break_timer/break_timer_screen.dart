import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/theme.dart';
import '../../../providers/break_timer_bloc.dart';

class BreakTimerScreen extends StatefulWidget {
  const BreakTimerScreen({super.key});

  @override
  State<BreakTimerScreen> createState() => _BreakTimerScreenState();
}

class _BreakTimerScreenState extends State<BreakTimerScreen> {
  final _durationController = TextEditingController(text: '15');

  @override
  Widget build(final BuildContext context) {
    return BlocListener<BreakTimerBloc, BreakTimerState>(
      listener: (final context, final state) {
        if (state is BreakTimerError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
              duration: const Duration(seconds: 4),
            ),
          );
        } else if (state is BreakTimerCompleted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Sesi istirahat selesai. Kembali bekerja!'),
              backgroundColor: AppColors.success,
              duration: Duration(seconds: 4),
            ),
          );
        }
      },
      child: BlocBuilder<BreakTimerBloc, BreakTimerState>(
        builder: (final context, final state) {
          final isLoading = state is BreakTimerLoading;
          final isActive = state is BreakTimerActive;
          int elapsedMinutes = 0;
          int durationMinutes = 15;

          if (state is BreakTimerActive) {
            elapsedMinutes = state.session.elapsedMinutes;
            durationMinutes = state.session.durationMinutes;
          }

          final progress = durationMinutes > 0
              ? (elapsedMinutes / durationMinutes).clamp(0.0, 1.0)
              : 0.0;

          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(title: const Text('Dynamic Break Timer')),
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
                        const Icon(Icons.timer, size: 64, color: AppColors.primary),
                        const SizedBox(height: 16),
                        const Text(
                          'Dynamic Break Timer',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Istirahat terstruktur untuk memulihkan fokus dan energi',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          height: 200,
                          width: 200,
                          child: Stack(
                            children: [
                              CircularProgressIndicator(
                                value: progress,
                                strokeWidth: 12,
                                backgroundColor: AppColors.heurifySilverSoft,
                                color: AppColors.primary,
                              ),
                              Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '${(progress * 100).toInt()}%',
                                      style: const TextStyle(
                                        fontSize: 32,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                    const Text(
                                      'Selesai',
                                      style: TextStyle(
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
                        Text(
                          'Durasi: $elapsedMinutes / $durationMinutes menit',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          isActive
                              ? 'Istirahat sedang berlangsung'
                              : 'Siap memulai istirahat',
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 600.ms),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _durationController,
                    decoration: const InputDecoration(
                      labelText: 'Durasi Istirahat (menit)',
                      hintText: 'Masukkan durasi',
                      prefixIcon: Icon(Icons.schedule),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 50,
                          child: ElevatedButton.icon(
                            onPressed: isLoading || isActive
                                ? null
                                : () => context.read<BreakTimerBloc>().add(
                                    StartBreakRequested(
                                        employeeId: '',
                                        durationMinutes:
                                            int.tryParse(
                                              _durationController.text,
                                            ) ??
                                            15,
                                        breakType: 'short',
                                      ),
                                  ),
                            icon: const Icon(Icons.play_circle),
                            label: const Text('Mulai Istirahat'),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SizedBox(
                          height: 50,
                          child: OutlinedButton.icon(
                            onPressed: isLoading || !isActive
                                ? null
                                : () => context.read<BreakTimerBloc>().add(
                                    const EndBreakRequested(employeeId: '',sessionId: ''),
                                  ),
                            icon: const Icon(Icons.stop_circle),
                            label: const Text('Selesai'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.warning,
                              side: const BorderSide(color: AppColors.warning),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: isLoading
                          ? null
                          : () => context.read<BreakTimerBloc>().add(
                              LoadBreakSummaryRequested(
                                employeeId: '',
                                date: DateTime.now(),
                              ),
                            ),
                      icon: const Icon(Icons.insert_chart),
                      label: const Text('Lihat Ringkasan Istirahat'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        side: const BorderSide(color: AppColors.primary),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
