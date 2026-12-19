import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'client.dart';
import 'core/config/app_config.dart';
import 'core/networking/client_provider.dart';
import 'core/theme/satark_theme.dart';
import 'features/shell/satark_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ProviderScope(child: SatarkApp()));
}

/// Root widget for Satark (PhishGuard PS5).
class SatarkApp extends ConsumerWidget {
  const SatarkApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final darkOverride = ref.watch(themeModeDarkProvider);
    final mode = switch (darkOverride) {
      true => ThemeMode.dark,
      false => ThemeMode.light,
      null => ThemeMode.system,
    };

    return MaterialApp(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: SatarkTheme.light(),
      darkTheme: SatarkTheme.dark(),
      themeMode: mode,
      home: const SatarkShell(),
    );
  }
}
