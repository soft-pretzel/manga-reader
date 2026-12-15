import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../shared/data/models/book_model.dart';
import '../../features/library/data/models/folder_model.dart';
import '../../features/library/data/models/server_model.dart';
import 'tables.dart';

part 'database.g.dart';

@DriftDatabase(tables: [Books, Folders, Servers])
class Database extends _$Database {
  Database([QueryExecutor? executor]) : super(executor ?? _openConnection());

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'manga_reader',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  }

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      beforeOpen: (details) async {
        await customStatement('PRAGMA foreign_keys = ON');
      },
      onCreate: (m) async {
        await m.createAll();
      },
    );
  }
}

@riverpod
Database database(Ref ref) {
  final db = Database();
  ref.onDispose(db.close);
  return db;
}
