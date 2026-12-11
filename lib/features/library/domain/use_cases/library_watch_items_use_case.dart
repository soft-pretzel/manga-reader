import '../../../../shared/domain/entities/library_item.dart';
import '../repositories/library_item_repository.dart';

class LibraryWatchItemsUseCase {
  final LibraryItemRepository libraryItemRepository;

  const LibraryWatchItemsUseCase(this.libraryItemRepository);

  Stream<List<LibraryItem>> call(int? parentId) {
    return libraryItemRepository.watchLibraryItems(parentId);
  }
}
