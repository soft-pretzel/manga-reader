import '../../../../shared/domain/entities/library_item.dart';
import '../repositories/library_item_repository.dart';

class WatchLibraryItems {
  final LibraryItemRepository libraryItemRepository;

  const WatchLibraryItems(this.libraryItemRepository);

  Stream<List<LibraryItem>> call(int? parentId) {
    return libraryItemRepository.watchLibraryItems(parentId);
  }
}
