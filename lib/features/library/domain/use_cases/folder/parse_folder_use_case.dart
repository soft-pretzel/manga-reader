import '../../entities/folder/folder.dart';
import '../../repositories/folder_repository.dart';

class ParseFolderUseCase {
  final FolderRepository repository;

  const ParseFolderUseCase(this.repository);

  Future<void> call(Folder folder) async {
    return await repository.parseFolder(folder);
  }
}
