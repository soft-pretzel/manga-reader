import '../../repositories/folder_repository.dart';

class DeleteFolder {
  final FolderRepository repository;

  const DeleteFolder(this.repository);

  Future<int> call(int id) async {
    return await repository.deleteFolder(id);
  }
}
