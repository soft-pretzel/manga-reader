import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../constants/shared_preferences_keys.dart';
import '../theme/app_theme.dart';
import 'shared_preferences_provider.dart';

part 'theme_provider.g.dart';

@riverpod
class Theme extends _$Theme {
  @override
  AppTheme build() {
    return AppTheme(
      color: Color(
        ref
                .watch(sharedPreferencesProvider)
                .getInt(SharedPreferencesKeys.themeColor) ??
            0xff6750a4,
      ),
      dynamicColor:
          ref
              .watch(sharedPreferencesProvider)
              .getBool(SharedPreferencesKeys.dynamicColor) ??
          false,
      mode:
          .values[ref
                  .watch(sharedPreferencesProvider)
                  .getInt(SharedPreferencesKeys.themeMode) ??
              ThemeMode.system.index],
      oledDarkMode:
          ref
              .watch(sharedPreferencesProvider)
              .getBool(SharedPreferencesKeys.oledDarkMode) ??
          false,
    );
  }

  void setThemeMode(ThemeMode mode) {
    state = state.copyWith(mode: mode);
    ref
        .read(sharedPreferencesProvider)
        .setInt(SharedPreferencesKeys.themeMode, mode.index);
  }

  void toggleDynamicColor() {
    state = state.copyWith(dynamicColor: !state.dynamicColor);
    ref
        .read(sharedPreferencesProvider)
        .setBool(SharedPreferencesKeys.dynamicColor, state.dynamicColor);
  }

  void toggleOledDarkMode() {
    state = state.copyWith(oledDarkMode: !state.oledDarkMode);
    ref
        .read(sharedPreferencesProvider)
        .setBool(SharedPreferencesKeys.oledDarkMode, state.oledDarkMode);
  }
}
