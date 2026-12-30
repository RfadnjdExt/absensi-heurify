import 'features/authentication/logout_screen.dart';
import 'main_shell.dart';
import 'features/authentication/register_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'features/authentication/pre_login_screen.dart';
import 'features/attendance/attendance_screen.dart';
import 'features/scheduling/scheduling_screen.dart';
import 'features/rhythm_story/rhythm_story_screen.dart';
import 'features/quiet_check_in/quiet_check_in_screen.dart';
import 'features/off_duty/off_duty_screen.dart';
import 'features/reconcile_timeline/reconcile_timeline_screen.dart';
import 'features/break_timer/break_timer_screen.dart';
import 'features/micro_win/micro_win_screen.dart';
import 'features/delay_signal/delay_signal_screen.dart';
import 'features/dead_zone/dead_zone_screen.dart';
import 'features/battery_thermal/battery_thermal_screen.dart';
import 'features/progressive_trust/progressive_trust_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(final RouteSettings settings) {
    switch (settings.name) {
      case '/register':
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case '/live-team-hub':
        return MaterialPageRoute(builder: (_) => const MainShell());
      case '/attendance':
        return MaterialPageRoute(builder: (_) => const AttendanceScreen());
      case '/scheduling':
        return MaterialPageRoute(builder: (_) => const SchedulingScreen());
      case '/rhythm-story':
        return MaterialPageRoute(builder: (_) => const RhythmStoryScreen());
      case '/quiet-checkin':
        return MaterialPageRoute(builder: (_) => const QuietCheckInScreen());
      case '/off-duty':
        return MaterialPageRoute(builder: (_) => const OffDutyScreen());
      case '/reconcile':
        return MaterialPageRoute(
          builder: (_) => const ReconcileTimelineScreen(),
        );
      case '/break-timer':
        return MaterialPageRoute(builder: (_) => const BreakTimerScreen());
      case '/micro-win':
        return MaterialPageRoute(builder: (_) => const MicroWinScreen());
      case '/delay-signal':
        return MaterialPageRoute(builder: (_) => const DelaySignalScreen());
      case '/dead-zone':
        return MaterialPageRoute(builder: (_) => const DeadZoneScreen());
      case '/battery-thermal':
        return MaterialPageRoute(builder: (_) => const BatteryThermalScreen());
      case '/progressive-trust':
        return MaterialPageRoute(
          builder: (_) => const ProgressiveTrustScreen(),
        );
      case '/logout':
        return MaterialPageRoute(builder: (_) => const LogoutScreen());
      default:
        return MaterialPageRoute(builder: (_) => const PreLoginScreen());
    }
  }
}
