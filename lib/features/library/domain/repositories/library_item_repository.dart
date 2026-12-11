import '../../../../shared/domain/entities/library_item.dart';

abstract class LibraryItemRepository {
  Stream<List<LibraryItem>> watchLibraryItems(int? parentId);
}
