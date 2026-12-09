import '../entities/folder/folder.dart';

abstract class FolderRepository {
  Future<Folder?> addFolder({int? parentId, String? path});
  Future<int> deleteFolder(int id);
  Future<void> parseFolder(Folder folder);
  Stream<List<String?>> watchFolderCovers(int id);
}
