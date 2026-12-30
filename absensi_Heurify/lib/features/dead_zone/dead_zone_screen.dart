import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/theme.dart';
import '../../../providers/dead_zone_bloc.dart';

class DeadZoneScreen extends StatefulWidget {
  const DeadZoneScreen({super.key});

  @override
  State<DeadZoneScreen> createState() => _DeadZoneScreenState();
}

class _DeadZoneScreenState extends State<DeadZoneScreen> {
  final TextEditingController _latController = TextEditingController(
    text: '-6.2088',
  );
  final TextEditingController _lngController = TextEditingController(
    text: '106.8456',
  );

  @override
  Widget build(final BuildContext context) {
    return BlocListener<DeadZoneBloc, DeadZoneState>(
      listener: (final context, final state) {
        if (state is DeadZoneError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
              duration: const Duration(seconds: 4),
            ),
          );
        }
      },
      child: BlocBuilder<DeadZoneBloc, DeadZoneState>(
        builder: (final context, final state) {
          final isLoading = state is DeadZoneLoading;
          String signalStatus = 'Belum diperiksa';
          Color statusColor = AppColors.heurifyGrey;
          int signalStrength = 0;
          bool isDeadZone = false;

          if (state is SignalStatusLoaded) {
            signalStatus = state.profile.signalStatus.toUpperCase();
            signalStrength = state.profile.signalStrengthPercent;
            isDeadZone = state.profile.isDeadZone;
            statusColor = isDeadZone
                ? AppColors.error
                : signalStrength < 30
                ? AppColors.warning
                : AppColors.success;
          }

          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(title: const Text('Dead-Zone Smart Profile')),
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
                        Icon(
                          Icons.signal_cellular_null,
                          size: 64,
                          color: statusColor,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Dead-Zone Smart Profile',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Pantau status sinyal zona kerja Anda',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _latController,
                                decoration: const InputDecoration(
                                  labelText: 'Latitude',
                                  prefixIcon: Icon(Icons.gps_fixed),
                                ),
                                keyboardType: TextInputType.number,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                controller: _lngController,
                                decoration: const InputDecoration(
                                  labelText: 'Longitude',
                                  prefixIcon: Icon(Icons.gps_fixed),
                                ),
                                keyboardType: TextInputType.number,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 50,
                          child: ElevatedButton.icon(
                            onPressed: isLoading
                                ? null
                                : () => context.read<DeadZoneBloc>().add(
                                    CheckSignalRequested(
                                      latitude:
                                          double.tryParse(
                                            _latController.text,
                                          ) ??
                                          -6.2088,
                                      longitude:
                                          double.tryParse(
                                            _lngController.text,
                                          ) ??
                                          106.8456,
                                    ),
                                  ),
                            icon: const Icon(Icons.search),
                            label: const Text('Cek Status Sinyal'),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: statusColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: statusColor),
                          ),
                          child: Column(
                            children: [
                              Text(
                                signalStatus,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: statusColor,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Kekuatan Sinyal: $signalStrength%',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.onSurface,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                isDeadZone
                                    ? 'Zona sinyal mati terdeteksi'
                                    : 'Sinyal stabil',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                              if (isDeadZone) ...[
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: AppColors.warning.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Row(
                                    children: [
                                      Icon(
                                        Icons.warning,
                                        color: AppColors.warning,
                                        size: 16,
                                      ),
                                      SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          'Gunakan mode offline. Data akan disinkron saat koneksi kembali.',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: AppColors.onSurfaceVariant,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          height: 50,
                          child: OutlinedButton.icon(
                            onPressed: isLoading
                                ? null
                                : () => context.read<DeadZoneBloc>().add(
                                    const LoadSignalHistoryRequested(
                                      employeeId: '',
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
