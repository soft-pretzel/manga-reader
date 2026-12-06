import '../../entities/folder/folder.dart';
import '../../repositories/folder_repository.dart';

class WatchAllFolders {
  final FolderRepository repository;

  const WatchAllFolders(this.repository);

  Stream<List<Folder>> call() {
    return repository.watchAllFolders();
  }
}
