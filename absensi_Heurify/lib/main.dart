import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'core/theme/theme.dart';
import 'app_router.dart';
import 'providers/app_providers.dart';

Future<void> main() async {
  await initializeDateFormatting('id_ID', null);
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AbsensiHeurifyApp());
}

class AbsensiHeurifyApp extends StatelessWidget {
  const AbsensiHeurifyApp({super.key});

  @override
  Widget build(final BuildContext context) {
    return AppProviders(
      child: MaterialApp(
        title: 'Absensi Heurify',
        debugShowCheckedModeBanner: false,
        builder: (final context, final child) {
          if (!kIsWeb) return child!;
          const phone = Size(390, 844);
          return ColoredBox(
            color: const Color(0xFF1E1E1E),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: FittedBox(
                  child: SizedBox.fromSize(
                    size: phone,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(32),
                      child: MediaQuery(
                        data: MediaQuery.of(context).copyWith(size: phone),
                        child: child!,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
        theme: AppTheme.lightTheme,
        onGenerateRoute: AppRouter.generateRoute,
        initialRoute: '/',
      ),
    );
  }
}

bool get isNativePlatform => !kIsWeb;
