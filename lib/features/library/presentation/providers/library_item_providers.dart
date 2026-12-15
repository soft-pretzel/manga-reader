import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../shared/domain/entities/library_item.dart';
import '../../domain/use_cases/library_watch_items_use_case.dart';
import '../../providers.dart';

part 'library_item_providers.g.dart';

@riverpod
Stream<List<LibraryItem>> watchLibraryItems(Ref ref, int? folderId) {
  return LibraryWatchItemsUseCase(ref.watch(libraryItemRepositoryProvider))(
    folderId,
  );
}
