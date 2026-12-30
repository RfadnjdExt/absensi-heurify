import 'package:material_ui/material_ui.dart';
import '../../core/theme/theme.dart';
import 'quiet_check_in_panel.dart';

class QuietCheckInScreen extends StatelessWidget {
  const QuietCheckInScreen({super.key});

  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Quiet Check-In')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: QuietCheckInPanel(),
      ),
    );
  }
}
