import 'package:drift/drift.dart';

import '../../../../../core/database/database.dart';
import '../../models/folder/folder_model.dart';
import '../../models/folder/folders_table.dart';

part 'folder_dao.g.dart';

@DriftAccessor(tables: [Folders])
class FolderDao extends DatabaseAccessor<Database> with _$FolderDaoMixin {
  FolderDao(super.attachedDatabase);

  Future<FolderModel> addFolder(FoldersCompanion folder) {
    return into(folders).insertReturning(folder);
  }

  Future<int> deleteFolder(int id) async {
    return await (delete(
      folders,
    )..where((folder) => folder.id.equals(id))).go();
  }

  Stream<List<FolderModel>> watchAllFolders() {
    return select(folders).watch();
  }
}
