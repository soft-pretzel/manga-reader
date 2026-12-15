import '../../../../shared/domain/entities/book.dart';
import '../repositories/book_repository.dart';

class BookGetUseCase {
  final BookRepository repository;

  const BookGetUseCase(this.repository);

  Future<Book> call(int id) {
    return repository.getBook(id);
  }
}
