import '../../domain/entities/folder/folder.dart';
import '../../domain/repositories/folder_repository.dart';
import '../sources/folder/folder_dao.dart';
import '../sources/folder/folder_data_source.dart';

class FolderRepositoryImpl implements FolderRepository {
  final FolderDao dao;
  final FolderDataSource folderDataSource;

  const FolderRepositoryImpl(this.dao, this.folderDataSource);

  @override
  Future<Folder?> addFolder() async {
    Folder? folder;
    final path = await folderDataSource.getFolderPath();
    if (path != null) {
      final model = await dao.addFolder(
        await folderDataSource.getFolderDetails(path),
      );
      folder = model.toEntity();
    }
    return folder;
  }

  @override
  Future<int> deleteFolder(int id) async {
    return await dao.deleteFolder(id);
  }

  @override
  Stream<List<Folder>> watchAllFolders() {
    return dao.watchAllFolders().map(
      (list) => list.map((model) {
        return model.toEntity().copyWith(
          covers: folderDataSource.getFolderCovers(model),
          itemCount: folderDataSource.getFolderItemCount(model.path),
        );
      }).toList(),
    );
  }
}
