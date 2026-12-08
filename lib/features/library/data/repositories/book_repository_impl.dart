import 'dart:io';

import '../../domain/entities/book/book.dart';
import '../../domain/repositories/book_repository.dart';
import '../sources/book/book_data_source.dart';

class BookRepositoryImpl implements BookRepository {
  final BookDataSource bookDataSource;

  const BookRepositoryImpl(this.bookDataSource);

  @override
  Future<Book?> addBook(int folderId, String path) async {
    final model = await bookDataSource.addBook(folderId, path);
    return model.toEntity();
  }

  @override
  Future<int> deleteBook(int id) async {
    return await bookDataSource.deleteBook(id);
  }

  @override
  Future<String> getBookCover(Book book) async {
    if (book.cover == null) {
      return await bookDataSource.getBookCover(book);
    } else if (!File(book.cover!).existsSync()) {
      return await bookDataSource.getBookCover(book);
    } else {
      return book.cover!;
    }
  }
}
