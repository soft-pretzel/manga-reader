import '../repositories/folder_repository.dart';

class WatchFolderCovers {
  final FolderRepository repository;

  const WatchFolderCovers(this.repository);

  Stream<List<String?>> call(int id) {
    return repository.watchFolderCovers(id);
  }
}
