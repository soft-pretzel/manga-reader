import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/library_item.dart';
import '../../domain/usecases/watch_all_library_items.dart';
import 'folder_providers.dart';
import 'server_providers.dart';

part 'library_item_providers.g.dart';

@riverpod
Stream<List<LibraryItem>> watchAllLibraryItems(Ref ref) {
  return WatchAllLibraryItems(
    folderRepository: ref.watch(folderRepositoryProvider),
    serverRepository: ref.watch(serverRepositoryProvider),
  )();
}
