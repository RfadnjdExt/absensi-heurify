import 'package:material_ui/material_ui.dart';

import '../models/check_in_model.dart';
import '../providers/check_in_provider.dart';

class CheckInButton extends StatelessWidget {
  const CheckInButton({super.key, required this.provider, required this.data});

  final CheckInProvider provider;
  final CheckInModel data;

  Future<void> _send(final BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final success = await provider.send(data);
    messenger.showSnackBar(SnackBar(
      content: Text(success ? 'Check-in terkirim.' : provider.errorMessage!),
    ));
  }

  @override
  Widget build(final BuildContext context) {
    return ListenableBuilder(
      listenable: provider,
      builder: (final context, _) => FilledButton(
        onPressed: provider.isLoading ? null : () => _send(context),
        child: Text(provider.isLoading ? 'Mengirim...' : 'Kirim Quiet Check-In'),
      ),
    );
  }
}
