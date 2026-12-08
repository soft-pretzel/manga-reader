import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../database/database.dart';
import '../theme/app_theme.dart';

part 'providers.g.dart';

@riverpod
Database database(Ref ref) {
  final db = Database();
  ref.onDispose(db.close);
  return db;
}

@riverpod
class Theme extends _$Theme {
  @override
  AppTheme build() {
    return const AppTheme();
  }
}
