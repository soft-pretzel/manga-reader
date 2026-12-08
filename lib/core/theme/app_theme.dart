import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:material_ui/material_ui.dart';

part 'app_theme.freezed.dart';

@freezed
abstract class AppTheme with _$AppTheme {
  const factory AppTheme({
    @Default(Color(0xff6750a4)) Color color,
    @Default(false) bool dynamicMode,
    @Default(ThemeMode.system) ThemeMode mode,
  }) = _AppTheme;
}
