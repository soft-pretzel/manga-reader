import '../../entities/book/book.dart';
import '../../repositories/book_repository.dart';

class WatchBooksByParentId {
  final BookRepository repository;

  const WatchBooksByParentId(this.repository);

  Stream<List<Book>> call(int parentId) {
    return repository.watchBooksByParentId(parentId);
  }
}
