import '../../entities/library_item/library_item.dart';
import '../../repositories/library_item_repository.dart';

class WatchRootLibraryItems {
  final LibraryItemRepository libraryItemRepository;

  const WatchRootLibraryItems(this.libraryItemRepository);

  Stream<List<LibraryItem>> call() {
    return libraryItemRepository.watchRootLibraryItems();
  }
}
