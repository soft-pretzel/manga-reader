import '../../entities/library_item/library_item.dart';
import '../../repositories/library_item_repository.dart';

class WatchRootLibraryItemsUseCase {
  final LibraryItemRepository libraryItemRepository;

  const WatchRootLibraryItemsUseCase(this.libraryItemRepository);

  Stream<List<LibraryItem>> call() {
    return libraryItemRepository.watchRootLibraryItems();
  }
}
