import '../entities/folder.dart';
import '../repositories/folder_repository.dart';

class FolderAddUseCase {
  final FolderRepository repository;

  const FolderAddUseCase(this.repository);

  Future<Folder?> call() async {
    return await repository.addFolder();
  }
}
