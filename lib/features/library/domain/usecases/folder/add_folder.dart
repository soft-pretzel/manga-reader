import '../../entities/folder/folder.dart';
import '../../repositories/folder_repository.dart';

class AddFolder {
  final FolderRepository repository;

  const AddFolder(this.repository);

  Future<Folder?> call({int? parentId, String? path}) async {
    return await repository.addFolder(parentId: parentId, path: path);
  }
}
