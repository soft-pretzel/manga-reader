import '../../repositories/folder_repository.dart';

class GetFolderCovers {
  final FolderRepository repository;

  const GetFolderCovers(this.repository);

  Future<List<String>> call(int id) async {
    return await repository.getFolderCovers(id);
  }
}
