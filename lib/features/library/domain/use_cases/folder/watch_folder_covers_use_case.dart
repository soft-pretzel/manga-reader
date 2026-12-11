import '../../repositories/folder_repository.dart';

class WatchFolderCoversUseCase {
  final FolderRepository repository;

  const WatchFolderCoversUseCase(this.repository);

  Stream<List<String?>> call(int id) {
    return repository.watchFolderCovers(id);
  }
}
