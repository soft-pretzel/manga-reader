import '../repositories/folder_repository.dart';

class FolderDeleteUseCase {
  final FolderRepository repository;

  const FolderDeleteUseCase(this.repository);

  Future<int> call(int id) async {
    return await repository.deleteFolder(id);
  }
}
