import '../../domain/entities/folder/folder.dart';
import '../../domain/repositories/folder_repository.dart';
import '../sources/book/book_data_source.dart';
import '../sources/folder/folder_data_source.dart';

class FolderRepositoryImpl implements FolderRepository {
  final BookDataSource bookDataSource;
  final FolderDataSource folderDataSource;

  const FolderRepositoryImpl({
    required this.bookDataSource,
    required this.folderDataSource,
  });

  @override
  Future<Folder?> addFolder() async {
    Folder? folder;
    final path = await folderDataSource.getFolderPath();
    if (path != null) {
      folder = (await folderDataSource.addFolder(
        await folderDataSource.createFolderCompanion(path, null),
      ))?.toEntity();
    }
    return folder;
  }

  @override
  Future<int> deleteFolder(int id) async {
    return await folderDataSource.deleteFolder(id);
  }

  @override
  Future<List<String>> getFolderCovers(int id) async {
    return await folderDataSource.getFolderCovers(id);
  }

  @override
  Future<void> parseFolder(Folder folder) async {
    final files = await folderDataSource.getFolderFiles(folder.path);
    for (final file in files) {
      if (await folderDataSource.isDir(file)) {
        await parseFolder(
          (await folderDataSource.addFolder(
            await folderDataSource.createFolderCompanion(file, folder.id),
          ))!.toEntity(),
        );
      } else {
        await bookDataSource.addBook(folder.id!, file);
      }
    }
  }
}
