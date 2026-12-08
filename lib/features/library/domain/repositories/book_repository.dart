import '../entities/book/book.dart';

abstract class BookRepository {
  Future<Book?> addBook(int folderId, String path);
  Future<int> deleteBook(int id);
  Future<String> getBookCover(Book book);
}
