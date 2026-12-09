import 'package:drift/drift.dart';

import '../../../../../core/database/database.dart';
import '../../models/folder/folder_model.dart';

class FolderDataSource {
  final Database database;

  const FolderDataSource(this.database);

  Future<FolderModel?> addFolder({
    required int itemCount,
    required DateTime lastModified,
    required String name,
    int? parentId,
    required String path,
  }) async {
    return await database
        .into(database.folders)
        .insertReturningOrNull(
          FoldersCompanion.insert(
            itemCount: itemCount,
            lastModified: lastModified,
            name: name,
            parentId: Value.absentIfNull(parentId),
            path: path,
          ),
          mode: .insertOrIgnore,
        );
  }

  Future<int> deleteFolder(int id) async {
    return await (database.delete(
      database.folders,
    )..where((folder) => folder.id.equals(id))).go();
  }

  Stream<List<FolderModel>> watchFoldersByParentId(int? parentId) {
    return (database.select(database.folders)..where(
          (folder) => parentId != null
              ? folder.parentId.equals(parentId)
              : folder.parentId.isNull(),
        ))
        .watch();
  }
}
