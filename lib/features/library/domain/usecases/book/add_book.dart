import '../../entities/book/book.dart';
import '../../repositories/book_repository.dart';

class AddBook {
  final BookRepository repository;

  const AddBook(this.repository);

  Future<Book?> call() async {
    return await repository.addBook();
  }
}
