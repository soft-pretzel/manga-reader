import '../repositories/folder_repository.dart';

class FolderWatchCoversUseCase {
  final FolderRepository repository;

  const FolderWatchCoversUseCase(this.repository);

  Stream<List<String?>> call(int id) {
    return repository.watchFolderCovers(id);
  }
}
