import '../../repositories/book_repository.dart';

class DeleteBook {
  final BookRepository repository;

  const DeleteBook(this.repository);

  Future<int> call(int id) async {
    return await repository.deleteBook(id);
  }
}
