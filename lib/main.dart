import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/providers/theme_provider.dart';
import 'core/routing/router.dart';

void main() {
  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    return DynamicColorBuilder(
      builder: (lightDynamic, darkDynamic) {
        final lightTheme = ThemeData(
          colorScheme: lightDynamic != null && theme.dynamicMode
              ? lightDynamic.harmonized()
              : ColorScheme.fromSeed(seedColor: theme.color),
        );
        final darkTheme = ThemeData(
          colorScheme: darkDynamic != null && theme.dynamicMode
              ? darkDynamic.harmonized()
              : ColorScheme.fromSeed(brightness: .dark, seedColor: theme.color),
        );
        return MaterialApp.router(
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: theme.mode,
          routerConfig: router,
        );
      },
    );
  }
}
