import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/providers/shared_preferences_provider.dart';
import 'core/providers/theme_provider.dart';
import 'core/routing/router.dart';

void main() async {
  final sharedPreferences = await SharedPreferencesWithCache.create(
    cacheOptions: const SharedPreferencesWithCacheOptions(),
  );
  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DynamicColorBuilder(
      builder: (lightDynamic, darkDynamic) {
        final color = ref.watch(themeProvider.select((theme) => theme.color));
        final dynamicMode = ref.watch(
          themeProvider.select((theme) => theme.dynamicColor),
        );
        ColorScheme lightColorScheme = lightDynamic != null && dynamicMode
            ? lightDynamic.harmonized()
            : ColorScheme.fromSeed(seedColor: color);
        ColorScheme darkColorScheme = darkDynamic != null && dynamicMode
            ? darkDynamic.harmonized()
            : ColorScheme.fromSeed(brightness: .dark, seedColor: color);
        if (ref.watch(themeProvider.select((theme) => theme.oledDarkMode))) {
          darkColorScheme = darkColorScheme.copyWith(surface: Colors.black);
        }
        return MaterialApp.router(
          theme: ThemeData(colorScheme: lightColorScheme),
          darkTheme: ThemeData(colorScheme: darkColorScheme),
          themeMode: ref.watch(themeProvider.select((theme) => theme.mode)),
          routerConfig: router,
        );
      },
    );
  }
}
