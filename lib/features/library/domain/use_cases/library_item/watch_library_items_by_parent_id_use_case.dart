import '../../entities/library_item/library_item.dart';
import '../../repositories/library_item_repository.dart';

class WatchLibraryItemsByParentIdUseCase {
  final LibraryItemRepository libraryItemRepository;

  const WatchLibraryItemsByParentIdUseCase(this.libraryItemRepository);

  Stream<List<LibraryItem>> call(int parentId) {
    return libraryItemRepository.watchLibraryItemsByParentId(parentId);
  }
}
