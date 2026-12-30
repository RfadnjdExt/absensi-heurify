import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/theme.dart';
import '../../../providers/battery_thermal_bloc.dart';

class BatteryThermalScreen extends StatefulWidget {
  const BatteryThermalScreen({super.key});

  @override
  State<BatteryThermalScreen> createState() => _BatteryThermalScreenState();
}

class _BatteryThermalScreenState extends State<BatteryThermalScreen> {
  @override
  Widget build(final BuildContext context) {
    return BlocListener<BatteryThermalBloc, BatteryThermalState>(
      listener: (final context, final state) {
        if (state is BatteryThermalError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
              duration: const Duration(seconds: 4),
            ),
          );
        } else if (state is PowerSaveActivated) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Mode hemat daya diaktifkan'),
              backgroundColor: AppColors.primary,
              duration: Duration(seconds: 4),
            ),
          );
        }
      },
      child: BlocBuilder<BatteryThermalBloc, BatteryThermalState>(
        builder: (final context, final state) {
          final isLoading = state is BatteryThermalLoading;
          int batteryLevel = 100;
          bool isCharging = false;
          double temperature = 25.0;
          String thermalState = 'normal';
          bool powerSave = false;

          if (state is BatteryThermalLoaded) {
            batteryLevel = state.status.batteryLevelPercent;
            isCharging = state.status.isCharging;
            temperature = state.status.temperatureCelsius;
            thermalState = state.status.thermalState;
            powerSave = state.status.isPowerSaveMode;
          }

          Color batteryColor = batteryLevel > 50
              ? AppColors.success
              : batteryLevel > 20
              ? AppColors.warning
              : AppColors.error;

          Color thermalColor = thermalState == 'normal'
              ? AppColors.success
              : thermalState == 'warm'
              ? AppColors.warning
              : AppColors.error;

          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(title: const Text('Low-Battery & Thermal Saver')),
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
                          Icons.battery_unknown,
                          size: 64,
                          color: batteryColor,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Battery & Thermal Status',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Pantau baterai dan suhu perangkat Anda',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.heurifyGreySoft,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Baterai',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.onSurface,
                                    ),
                                  ),
                                  Text(
                                    '$batteryLevel%',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w700,
                                      color: batteryColor,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              LinearProgressIndicator(
                                value: batteryLevel / 100,
                                backgroundColor: AppColors.heurifySilverSoft,
                                color: batteryColor,
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Icon(
                                    isCharging
                                        ? Icons.battery_charging_full
                                        : Icons.battery_full,
                                    size: 16,
                                    color: batteryColor,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    isCharging
                                        ? 'Sedang mengisi daya'
                                        : 'Tidak mengisi daya',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.heurifyGreySoft,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Suhu',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.onSurface,
                                    ),
                                  ),
                                  Text(
                                    '${temperature.toStringAsFixed(1)}°C',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w700,
                                      color: thermalColor,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                thermalState.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: thermalColor,
                                ),
                              ),
                              const SizedBox(height: 8),
                              LinearProgressIndicator(
                                value: thermalState == 'critical'
                                    ? 1.0
                                    : thermalState == 'hot'
                                    ? 0.75
                                    : thermalState == 'warm'
                                    ? 0.5
                                    : 0.25,
                                backgroundColor: AppColors.heurifySilverSoft,
                                color: thermalColor,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.heurifyBlueSoft,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Mode Hemat Daya',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryDark,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Aktifkan untuk memperpanjang baterai',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.primaryDark.withValues(alpha: 
                                        0.7,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Switch(
                                value: powerSave,
                                onChanged: isLoading
                                    ? null
                                    : (_) => context
                                          .read<BatteryThermalBloc>()
                                          .add(
                                            const ActivatePowerSaveRequested(employeeId: ''),
                                          ),
                                activeThumbColor: AppColors.primary,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          height: 50,
                          child: ElevatedButton.icon(
                            onPressed: isLoading
                                ? null
                                : () => context.read<BatteryThermalBloc>().add(
                                    const CheckBatteryThermalRequested(
                                      employeeId: '',
                                    ),
                                  ),
                            icon: const Icon(Icons.refresh),
                            label: const Text('Cek Ulang Status'),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 50,
                          child: OutlinedButton.icon(
                            onPressed: isLoading
                                ? null
                                : () => context.read<BatteryThermalBloc>().add(
                                    const LoadBatteryThermalHistoryRequested(
                                      employeeId: '',
                                    ),
                                  ),
                            icon: const Icon(Icons.history),
                            label: const Text('Lihat Riwayat'),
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
