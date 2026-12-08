import '../entities/folder/folder.dart';

abstract class FolderRepository {
  Future<Folder?> addFolder();
  Future<int> deleteFolder(int id);
  Future<List<String>> getFolderCovers(int id);
  Future<void> parseFolder(Folder folder);
}
