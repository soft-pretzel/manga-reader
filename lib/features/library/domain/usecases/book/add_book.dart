import '../../entities/book/book.dart';
import '../../repositories/book_repository.dart';

class AddBook {
  final BookRepository repository;

  const AddBook(this.repository);

  Future<Book?> call(int folderId, String path) async {
    return await repository.addBook(folderId, path);
  }
}
