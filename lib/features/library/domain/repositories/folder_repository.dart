import '../entities/folder/folder.dart';

abstract class FolderRepository {
  Future<Folder?> addFolder();
  Future<int> deleteFolder(int id);
  Stream<List<Folder>> watchAllFolders();
}
