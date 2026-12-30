import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_bloc.dart';
import 'attendance_bloc.dart';
import 'team_hub_bloc.dart';
import 'scheduling_bloc.dart';
import 'rhythm_bloc.dart';
import 'break_timer_bloc.dart';
import 'micro_win_bloc.dart';
import 'delay_signal_bloc.dart';
import 'dead_zone_bloc.dart';
import 'battery_thermal_bloc.dart';
import 'progressive_trust_bloc.dart';

class AppProviders extends StatelessWidget {
  final Widget child;

  const AppProviders({super.key, required this.child});

  @override
  Widget build(final BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc()..add(const AuthCheckRequested())),
        BlocProvider(create: (_) => AttendanceBloc()),
        BlocProvider(create: (_) => TeamHubBloc()),
        BlocProvider(create: (_) => SchedulingBloc()),
        BlocProvider(create: (_) => RhythmBloc()),
        BlocProvider(create: (_) => BreakTimerBloc()),
        BlocProvider(create: (_) => MicroWinBloc()),
        BlocProvider(create: (_) => DelaySignalBloc()),
        BlocProvider(create: (_) => DeadZoneBloc()),
        BlocProvider(create: (_) => BatteryThermalBloc()),
        BlocProvider(create: (_) => ProgressiveTrustBloc()),
      ],
      child: child,
    );
  }
}
