import 'dart:async';

import '../../../../shared/domain/entities/library_item.dart';
import '../../domain/repositories/library_item_repository.dart';
import '../../../../shared/data/data_sources/book_data_source.dart';
import '../data_sources/folder_data_source.dart';
import '../data_sources/server_data_source.dart';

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
  Stream<List<LibraryItem>> watchLibraryItems(int? parentId) {
    final controller = StreamController<List<LibraryItem>>();
    folderDataSource.watchFoldersByParentId(parentId).listen((folders) {
      if (parentId == null) {
        serverDataSource.watchAllServers().listen((servers) {
          final items = [
            ...servers,
            ...folders.map((folder) => folder.toEntity()),
          ];
          items.sort((a, b) => a.getName().compareTo(b.getName()));
          controller.sink.add(items);
        });
      } else {
        bookDataSource.watchBooksByFolderId(parentId).listen((books) {
          final items = [
            ...books,
            ...folders.map((folder) => folder.toEntity()),
          ];
          items.sort((a, b) => a.getName().compareTo(b.getName()));
          controller.sink.add(items);
        });
      }
    });
    return controller.stream;
  }
}
