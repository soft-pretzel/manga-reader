import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../domain/entities/library_item/library_item.dart';
import '../../../domain/usecases/library_item/watch_all_library_items.dart';
import '../folder/folder_providers.dart';
import '../server/server_providers.dart';

part 'library_item_providers.g.dart';

@riverpod
Stream<List<LibraryItem>> watchAllLibraryItems(Ref ref) {
  return WatchAllLibraryItems(
    folderRepository: ref.watch(folderRepositoryProvider),
    serverRepository: ref.watch(serverRepositoryProvider),
  )();
}
