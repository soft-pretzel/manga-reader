import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/database/database.dart';
import '../../core/services/local_storage_service.dart';
import '../../shared/data/data_sources/book_data_source.dart';
import 'data/data_sources/folder_data_source.dart';
import 'data/data_sources/server_data_source.dart';
import 'data/repositories/folder_repository_impl.dart';
import 'data/repositories/library_item_repository_impl.dart';
import 'data/repositories/server_repository_impl.dart';
import 'domain/repositories/folder_repository.dart';
import 'domain/repositories/library_item_repository.dart';
import 'domain/repositories/server_repository.dart';

part 'providers.g.dart';

@riverpod
BookDataSource bookDataSource(Ref ref) {
  return BookDataSource(ref.watch(databaseProvider));
}

@riverpod
FolderDataSource folderDataSource(Ref ref) {
  return FolderDataSource(ref.watch(databaseProvider));
}

@riverpod
FolderRepository folderRepository(Ref ref) {
  return FolderRepositoryImpl(
    bookDataSource: ref.watch(bookDataSourceProvider),
    folderDataSource: ref.watch(folderDataSourceProvider),
    localStorageService: ref.watch(localStorageServiceProvider),
  );
}

@riverpod
LibraryItemRepository libraryItemRepository(Ref ref) {
  return LibraryItemRepositoryImpl(
    bookDataSource: ref.watch(bookDataSourceProvider),
    folderDataSource: ref.watch(folderDataSourceProvider),
    serverDataSource: ref.watch(serverDataSourceProvider),
  );
}

@riverpod
ServerDataSource serverDataSource(Ref ref) {
  return ServerDataSource(ref.watch(databaseProvider));
}

@riverpod
ServerRepository serverRepository(Ref ref) {
  return ServerRepositoryImpl(ref.watch(serverDataSourceProvider));
}
