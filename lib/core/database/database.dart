import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/library/data/models/folder/folder_model.dart';
import '../../features/library/data/models/server/server_model.dart';
import '../../features/library/data/models/folder/folders_table.dart';
import '../../features/library/data/models/server/servers_table.dart';

part 'database.g.dart';

@DriftDatabase(tables: [Folders, Servers])
class Database extends _$Database {
  Database([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'manga_reader',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  }
}
