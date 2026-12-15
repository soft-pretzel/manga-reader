import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'shared_preferences_service.g.dart';

class SharedPreferencesService {
  final SharedPreferencesWithCache prefs;

  const SharedPreferencesService(this.prefs);

  static const _dynamicColorKey = 'dynamic_color';
  static const _oledDarkModeKey = 'oled_dark_mode';
  static const _themeColorKey = 'theme_color';
  static const _themeModeKey = 'theme_mode';

  bool getDynamicColor() {
    return prefs.getBool(_dynamicColorKey) ?? false;
  }

  bool getOledDarkMode() {
    return prefs.getBool(_oledDarkModeKey) ?? false;
  }

  int getThemeColor() {
    return prefs.getInt(_themeColorKey) ?? 0xff6750a4;
  }

  int getThemeMode() {
    return prefs.getInt(_themeModeKey) ?? ThemeMode.system.index;
  }
}

@riverpod
SharedPreferencesWithCache sharedPreferencesWithCache(Ref ref) {
  throw UnimplementedError();
}

@riverpod
SharedPreferencesService sharedPreferencesService(Ref ref) {
  return SharedPreferencesService(
    ref.watch(sharedPreferencesWithCacheProvider),
  );
}
