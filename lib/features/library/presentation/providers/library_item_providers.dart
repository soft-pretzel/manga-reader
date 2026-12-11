import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/library_item_repository_impl.dart';
import '../../../../shared/domain/entities/library_item.dart';
import '../../domain/repositories/library_item_repository.dart';
import '../../domain/use_cases/library_watch_items_use_case.dart';
import 'book_providers.dart';
import 'folder_providers.dart';
import 'server_providers.dart';

part 'library_item_providers.g.dart';

@riverpod
LibraryItemRepository libraryItemRepository(Ref ref) {
  return LibraryItemRepositoryImpl(
    bookDataSource: ref.watch(bookDataSourceProvider),
    folderDataSource: ref.watch(folderDataSourceProvider),
    serverDataSource: ref.watch(serverDataSourceProvider),
  );
}

@riverpod
Stream<List<LibraryItem>> watchLibraryItems(Ref ref, int? folderId) {
  return LibraryWatchItemsUseCase(ref.watch(libraryItemRepositoryProvider))(
    folderId,
  );
}
