import '../entities/folder.dart';
import '../repositories/folder_repository.dart';

class ParseFolder {
  final FolderRepository repository;

  const ParseFolder(this.repository);

  Future<void> call(Folder folder) {
    return repository.parseFolder(folder);
  }
}
