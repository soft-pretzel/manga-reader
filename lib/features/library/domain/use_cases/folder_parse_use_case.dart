import '../entities/folder.dart';
import '../repositories/folder_repository.dart';

class FolderParseUseCase {
  final FolderRepository repository;

  const FolderParseUseCase(this.repository);

  Future<void> call(Folder folder) async {
    return await repository.parseFolder(folder);
  }
}
