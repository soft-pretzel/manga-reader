import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/di/injection.dart';
import 'core/routing/router.dart';
import 'core/services/shared_preferences_service.dart';
import 'core/theme/theme.dart';

void main() async {
  final prefs = await SharedPreferencesWithCache.create(
    cacheOptions: const SharedPreferencesWithCacheOptions(),
  );
  configureDependencies();
  runApp(
    ProviderScope(
      overrides: [sharedPreferencesWithCacheProvider.overrideWithValue(prefs)],
      child: const MainApp(),
    ),
  );
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    return DynamicColorBuilder(
      builder: (lightDynamic, darkDynamic) {
        ColorScheme lightColorScheme =
            lightDynamic != null && theme.dynamicColor
            ? lightDynamic.harmonized()
            : ColorScheme.fromSeed(seedColor: theme.color);
        ColorScheme darkColorScheme = darkDynamic != null && theme.dynamicColor
            ? darkDynamic.harmonized()
            : ColorScheme.fromSeed(brightness: .dark, seedColor: theme.color);
        if (theme.oledDarkMode) {
          darkColorScheme = darkColorScheme.copyWith(surface: Colors.black);
        }
        return MaterialApp.router(
          theme: ThemeData(colorScheme: lightColorScheme),
          darkTheme: ThemeData(colorScheme: darkColorScheme),
          themeMode: theme.mode,
          routerConfig: router,
        );
      },
    );
  }
}
