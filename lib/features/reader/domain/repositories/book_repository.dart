import 'dart:typed_data';

import '../../../../shared/domain/entities/book.dart';

abstract class BookRepository {
  Future<Book> getBook(int id);
  Stream<List<Uint8List?>> getPages(Book book);
  Future<void> setCurrentPage(int id, int currentPage);
  Future<void> setReadingStatus(int id, int status);
}
