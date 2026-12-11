import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:material_ui/material_ui.dart';

part 'app_theme.freezed.dart';

@freezed
abstract class AppTheme with _$AppTheme {
  const factory AppTheme({
    required Color color,
    required bool dynamicColor,
    required ThemeMode mode,
    required bool oledDarkMode,
  }) = _AppTheme;
}
