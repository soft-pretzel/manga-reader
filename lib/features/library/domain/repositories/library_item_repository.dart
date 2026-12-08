import '../entities/library_item/library_item.dart';

abstract class LibraryItemRepository {
  Stream<List<LibraryItem>> watchLibraryItemsByParentId(int parentId);
  Stream<List<LibraryItem>> watchRootLibraryItems();
}
