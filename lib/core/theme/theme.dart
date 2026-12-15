import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../services/shared_preferences_service.dart';

part 'theme.freezed.dart';
part 'theme.g.dart';

@freezed
abstract class AppTheme with _$AppTheme {
  const factory AppTheme({
    required Color color,
    required bool dynamicColor,
    required ThemeMode mode,
    required bool oledDarkMode,
  }) = _AppTheme;
}

@riverpod
class Theme extends _$Theme {
  @override
  AppTheme build() {
    return AppTheme(
      color: Color(ref.read(sharedPreferencesServiceProvider).getThemeColor()),
      dynamicColor: ref
          .read(sharedPreferencesServiceProvider)
          .getDynamicColor(),
      mode: ThemeMode
          .values[ref.read(sharedPreferencesServiceProvider).getThemeMode()],
      oledDarkMode: ref
          .read(sharedPreferencesServiceProvider)
          .getOledDarkMode(),
    );
  }

  void setColor(Color color) {
    state = state.copyWith(color: color);
  }

  void setMode(ThemeMode mode) {
    state = state.copyWith(mode: mode);
  }

  void toggleDynamicColor() {
    state = state.copyWith(dynamicColor: !state.dynamicColor);
  }

  void toggleOledDarkMode() {
    state = state.copyWith(oledDarkMode: !state.oledDarkMode);
  }
}
