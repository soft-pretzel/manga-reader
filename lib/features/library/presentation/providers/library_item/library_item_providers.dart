import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/repositories/library_item_repository_impl.dart';
import '../../../domain/entities/library_item/library_item.dart';
import '../../../domain/repositories/library_item_repository.dart';
import '../../../domain/use_cases/library_item/watch_library_items_by_parent_id_use_case.dart';
import '../../../domain/use_cases/library_item/watch_root_library_items_use_case.dart';
import '../book/book_providers.dart';
import '../folder/folder_providers.dart';
import '../server/server_providers.dart';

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
  if (folderId != null) {
    return WatchLibraryItemsByParentIdUseCase(
      ref.watch(libraryItemRepositoryProvider),
    )(folderId);
  } else {
    return WatchRootLibraryItemsUseCase(
      ref.watch(libraryItemRepositoryProvider),
    )();
  }
}
