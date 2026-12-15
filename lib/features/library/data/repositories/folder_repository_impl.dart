import 'dart:async';

import '../../../../core/services/local_storage_service.dart';
import '../../../../shared/domain/entities/book.dart';
import '../../domain/entities/folder.dart';
import '../../domain/repositories/folder_repository.dart';
import '../../../../shared/data/data_sources/book_data_source.dart';
import '../data_sources/folder_data_source.dart';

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
  Future<Folder?> addFolder() async {
    final path = await localStorageService.pickDirectory();
    return path != null
        ? (await folderDataSource.addFolder(
            itemCount: await localStorageService.getDirectoryItemCount(path),
            lastModified: await localStorageService.getLastModified(path),
            name: await localStorageService.getName(path),
            path: path,
          ))?.toEntity()
        : null;
  }

  @override
  Future<int> deleteFolder(int id) async {
    return await folderDataSource.deleteFolder(id);
  }

  @override
  Future<void> parseFolder(Folder folder) async {
    final items = await localStorageService.getDirectoryItems(folder.path);
    for (final item in items) {
      if (await localStorageService.isDir(item)) {
        await parseFolder(
          (await folderDataSource.addFolder(
            itemCount: await localStorageService.getDirectoryItemCount(item),
            lastModified: await localStorageService.getLastModified(item),
            name: await localStorageService.getName(item),
            parentId: folder.id,
            path: item,
          ))!.toEntity(),
        );
      } else {
        final book = (await bookDataSource.addBook(
          folderId: folder.id!,
          lastModified: await localStorageService.getLastModified(item),
          pageCount: await localStorageService.getBookPageCount(item),
          path: item,
          series: folder.name,
          title: await localStorageService.getName(item),
        ))!.toEntity();
        await bookDataSource.updateBookCover(
          book.id,
          localStorageService.saveBookCover(book),
        );
      }
    }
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
            if (items[i] is Book) {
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

  // @override
  // Stream<int> watchFolderTotalItems(int id) {
  //   final controller = StreamController<int>();
  //   folderDataSource.watchFoldersByParentId(id).listen((folders) {
  //     bookDataSource.watchBooksByFolderId(id).listen((books) {
  //       final items = [...books, ...folders.map((folder) => folder.toEntity())];
  //       for (final item in items) {
  //         if (item.runtimeType == Folder) {
  //         } else {
  //           watchFolderCovers((items[i] as Folder).id!).listen((subFolders) {
  //             covers.add(subFolders.first);
  //           }, cancelOnError: true);
  //         }
  //       }
  //       controller.sink.add(covers);
  //     });
  //   });
  //   return controller.stream;
  // }
}
