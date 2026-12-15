import 'package:drift/drift.dart';

import '../../../core/database/database.dart';
import '../../domain/entities/book.dart';
import '../models/book_model.dart';

class BookDataSource {
  final Database database;

  const BookDataSource(this.database);

  Future<BookModel?> addBook({
    required int folderId,
    required DateTime lastModified,
    required int pageCount,
    required String path,
    required String series,
    required String title,
  }) {
    return database
        .into(database.books)
        .insertReturningOrNull(
          BooksCompanion.insert(
            folderId: folderId,
            lastModified: lastModified,
            pageCount: pageCount,
            path: path,
            series: series,
            title: title,
          ),
          mode: .insertOrIgnore,
        );
  }

  Future<int> deleteBook(int id) {
    return (database.delete(
      database.books,
    )..where((book) => book.id.equals(id))).go();
  }

  Future<Book> getBook(int id) {
    return (database.select(database.books)
          ..where((book) => book.id.equals(id)))
        .map((book) => book.toEntity())
        .getSingle();
  }

  Future<List<Book>> getBooksByFolderId(int folderId) {
    return (database.select(database.books)
          ..where((book) => book.folderId.equals(folderId)))
        .map((book) => book.toEntity())
        .get();
  }

  Future<void> setCurrentPage(int id, int currentPage) {
    return (database.update(database.books)
          ..where((book) => book.id.equals(id)))
        .write(BooksCompanion(currentPage: Value(currentPage)));
  }

  Future<void> setReadingStatus(int id, int status) async {
    await (database.update(database.books)..where((book) => book.id.equals(id)))
        .write(BooksCompanion(status: Value(status)));
  }

  Future<int> updateBookCover(int id, Future<String> cover) async {
    return (database.update(database.books)
          ..where((book) => book.id.equals(id)))
        .write(BooksCompanion(cover: Value(await cover)));
  }

  Stream<List<Book>> watchBooksByFolderId(int folderId) {
    return (database.select(database.books)
          ..where((book) => book.folderId.equals(folderId)))
        .map((model) => model.toEntity())
        .watch();
  }
}
