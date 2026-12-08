import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../theme/app_theme.dart';

part 'theme_provider.g.dart';

@riverpod
class Theme extends _$Theme {
  @override
  AppTheme build() {
    return const AppTheme();
  }

  void setColor(Color color) {
    state = state.copyWith(color: color);
  }

  void setMode(ThemeMode mode) {
    state = state.copyWith(mode: mode);
  }

  void toggleDynamicMode() {
    state = state.copyWith(dynamicMode: !state.dynamicMode);
  }
}
