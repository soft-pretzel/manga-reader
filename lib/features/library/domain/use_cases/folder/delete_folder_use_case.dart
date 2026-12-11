import '../../repositories/folder_repository.dart';

class DeleteFolderUseCase {
  final FolderRepository repository;

  const DeleteFolderUseCase(this.repository);

  Future<int> call(int id) async {
    return await repository.deleteFolder(id);
  }
}
