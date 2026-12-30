import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/theme.dart';
import '../../../providers/delay_signal_bloc.dart';

class DelaySignalScreen extends StatefulWidget {
  const DelaySignalScreen({super.key});

  @override
  State<DelaySignalScreen> createState() => _DelaySignalScreenState();
}

class _DelaySignalScreenState extends State<DelaySignalScreen> {
  final _reasonController = TextEditingController();
  String _selectedLevel = 'light';
  int _estimatedDelay = 15;

  final List<String> _levels = ['light', 'medium', 'heavy'];

  @override
  Widget build(final BuildContext context) {
    return BlocListener<DelaySignalBloc, DelaySignalState>(
      listener: (final context, final state) {
        if (state is DelaySignalError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
              duration: const Duration(seconds: 4),
            ),
          );
        } else if (state is DelaySignalSent) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Sinyal keterlambatan dikirim ke atasan'),
              backgroundColor: AppColors.primary,
              duration: Duration(seconds: 4),
            ),
          );
          _reasonController.clear();
        } else if (state is DelaySignalAcknowledged) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Sinyal telah diakui oleh atasan'),
              backgroundColor: AppColors.success,
              duration: Duration(seconds: 4),
            ),
          );
        }
      },
      child: BlocBuilder<DelaySignalBloc, DelaySignalState>(
        builder: (final context, final state) {
          final isLoading = state is DelaySignalLoading;

          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(title: const Text('Graceful Delay Signal')),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.heurifyGoldSoft,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.notifications_none,
                          size: 64,
                          color: AppColors.heurifyGold,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Graceful Delay Signal',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Beritahu atasan tentang keterlambatan secara sopan',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        TextField(
                          controller: _reasonController,
                          decoration: const InputDecoration(
                            labelText: 'Alasan Keterlambatan',
                            hintText: 'Mis: Macet di jalan raya',
                            prefixIcon: Icon(Icons.event_busy),
                          ),
                          maxLines: 2,
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          initialValue: _selectedLevel,
                          decoration: const InputDecoration(
                            labelText: 'Tingkat Escalation',
                            prefixIcon: Icon(Icons.warning),
                          ),
                          items: _levels.map((final level) {
                            return DropdownMenuItem(
                              value: level,
                              child: Text(level.toUpperCase()),
                            );
                          }).toList(),
                          onChanged: (final val) =>
                              setState(() => _selectedLevel = val!),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Text(
                              'Estimasi Keterlambatan: $_estimatedDelay menit',
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Slider(
                                value: _estimatedDelay.toDouble(),
                                min: 5,
                                max: 120,
                                divisions: 23,
                                label: '$_estimatedDelay menit',
                                onChanged: (final val) => setState(
                                  () => _estimatedDelay = val.round(),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          height: 56,
                          child: ElevatedButton.icon(
                            onPressed: isLoading
                                ? null
                                : () => context.read<DelaySignalBloc>().add(
                                    SendDelaySignalRequested(
                                        employeeId: '',
                                        reason: _reasonController.text,
                                        escalationLevel: _selectedLevel,
                                        estimatedDelayMinutes: _estimatedDelay,
                                      ),
                                  ),
                            icon: const Icon(Icons.send),
                            label: const Text('Kirim Sinyal'),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 600.ms),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: isLoading
                          ? null
                          : () => context.read<DelaySignalBloc>().add(
                              LoadDelaySignalHistoryRequested(
                                employeeId: '',
                                periodStart: DateTime.now().subtract(
                                  const Duration(days: 7),
                                ),
                                periodEnd: DateTime.now(),
                              ),
                            ),
                      icon: const Icon(Icons.history),
                      label: const Text('Lihat Riwayat Sinyal'),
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
