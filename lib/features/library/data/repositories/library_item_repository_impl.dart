import 'dart:async';

import '../../domain/entities/library_item/library_item.dart';
import '../../domain/repositories/library_item_repository.dart';
import '../data_sources/book/book_data_source.dart';
import '../data_sources/folder/folder_data_source.dart';
import '../data_sources/server/server_data_source.dart';

class LibraryItemRepositoryImpl implements LibraryItemRepository {
  final BookDataSource bookDataSource;
  final FolderDataSource folderDataSource;
  final ServerDataSource serverDataSource;

  const LibraryItemRepositoryImpl({
    required this.bookDataSource,
    required this.folderDataSource,
    required this.serverDataSource,
  });

  @override
  Stream<List<LibraryItem>> watchLibraryItemsByParentId(int parentId) {
    final controller = StreamController<List<LibraryItem>>();
    final books = bookDataSource.watchBooksByFolderId(parentId);
    final folders = folderDataSource.watchFoldersByParentId(parentId);
    books.listen((books) {
      folders.listen((folders) {
        final items = [...books, ...folders.map((folder) => folder.toEntity())];
        items.sort((a, b) => a.getName().compareTo(b.getName()));
        controller.sink.add(items);
      });
    });
    return controller.stream;
  }

  @override
  Stream<List<LibraryItem>> watchRootLibraryItems() {
    final controller = StreamController<List<LibraryItem>>();
    final folders = folderDataSource.watchFoldersByParentId(null);
    final servers = serverDataSource.watchAllServers();
    folders.listen((folders) {
      servers.listen((servers) {
        final items = [
          ...folders.map((folder) => folder.toEntity()),
          ...servers,
        ];
        items.sort((a, b) => a.getName().compareTo(b.getName()));
        controller.sink.add(items);
      });
    });
    return controller.stream;
  }
}
