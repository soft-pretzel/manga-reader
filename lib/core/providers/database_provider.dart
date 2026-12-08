import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../database/database.dart';

part 'database_provider.g.dart';

@riverpod
Database database(Ref ref) {
  final db = Database();
  ref.onDispose(db.close);
  return db;
}
