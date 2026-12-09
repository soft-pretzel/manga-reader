import '../../repositories/folder_repository.dart';

class GetFolderCovers {
  final FolderRepository repository;

  const GetFolderCovers(this.repository);

  Stream<List<String?>> call(int id) {
    return repository.watchFolderCovers(id);
  }
}
