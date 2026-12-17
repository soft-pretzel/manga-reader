import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../shared/domain/entities/library_item.dart';
import '../../domain/use_cases/watch_library_items.dart';
import '../../providers.dart';

part 'library_item_providers.g.dart';

@riverpod
Stream<List<LibraryItem>> watchLibraryItems(Ref ref, int? folderId) {
  return WatchLibraryItems(ref.watch(libraryItemRepositoryProvider))(folderId);
}
