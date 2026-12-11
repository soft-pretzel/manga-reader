import '../../entities/folder/folder.dart';
import '../../repositories/folder_repository.dart';

class AddFolderUseCase {
  final FolderRepository repository;

  const AddFolderUseCase(this.repository);

  Future<Folder?> call() async {
    return await repository.addFolder();
  }
}
