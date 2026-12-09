import 'dart:async';

import '../../../../core/services/local_storage_service.dart';
import '../../domain/entities/book/book.dart';
import '../../domain/entities/folder/folder.dart';
import '../../domain/repositories/folder_repository.dart';
import '../sources/book/book_data_source.dart';
import '../sources/folder_data_source.dart';

class FolderRepositoryImpl implements FolderRepository {
  final BookDataSource bookDataSource;
  final FolderDataSource folderDataSource;
  final LocalStorageService localStorageService;

  const FolderRepositoryImpl({
    required this.bookDataSource,
    required this.folderDataSource,
    required this.localStorageService,
  });

  @override
  Future<Folder?> addFolder({int? parentId, String? path}) async {
    path ??= await localStorageService.pickDirectory();
    return path != null
        ? (await folderDataSource.addFolder(
            itemCount: await localStorageService.getDirectoryItemCount(path),
            lastModified: await localStorageService.getLastModified(path),
            name: await localStorageService.getName(path),
            parentId: parentId,
            path: path,
          ))?.toEntity()
        : null;
  }

  @override
  Future<int> deleteFolder(int id) async {
    return await folderDataSource.deleteFolder(id);
  }

  @override
  Stream<List<String?>> watchFolderCovers(int id) {
    final controller = StreamController<List<String?>>();
    folderDataSource.watchFoldersByParentId(id).listen((folders) {
      bookDataSource.watchBooksByFolderId(id).listen((books) {
        final items = [...books, ...folders.map((folder) => folder.toEntity())];
        items.sort((a, b) => a.getName().compareTo(b.getName()));
        final covers = <String?>[];
        for (int i = 0; i < 3; i++) {
          if (items.elementAtOrNull(i) != null) {
            if (items[i].runtimeType == Book) {
              covers.add(items[i].getCover());
            } else {
              watchFolderCovers((items[i] as Folder).id!).listen((subFolders) {
                if (subFolders.isNotEmpty) {
                  covers.add(subFolders.first);
                }
              }, cancelOnError: true);
            }
          }
        }
        controller.sink.add(covers);
      });
    });
    return controller.stream;
  }

  @override
  Future<void> parseFolder(Folder folder) async {
    final files = await localStorageService.getDirectoryItems(folder.path);
    for (final file in files) {
      if (await localStorageService.isDir(file)) {
        await parseFolder((await addFolder(parentId: folder.id, path: file))!);
      } else {
        await bookDataSource.addBook(folder.id!, file);
      }
    }
  }
}
