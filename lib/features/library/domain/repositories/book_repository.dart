import '../entities/book/book.dart';

abstract class BookRepository {
  Future<Book?> addBook();
  Future<int> deleteBook(int id);
  Stream<List<Book>> watchBooksByParentId(int parentId);
}
