import 'dart:typed_data';

import '../../../../core/services/local_storage_service.dart';
import '../../../../shared/data/data_sources/book_data_source.dart';
import '../../../../shared/domain/entities/book.dart';
import '../../domain/repositories/book_repository.dart';

class BookRepositoryImpl implements BookRepository {
  final BookDataSource bookDataSource;
  final LocalStorageService localStorageService;

  const BookRepositoryImpl(this.bookDataSource, this.localStorageService);

  @override
  Future<Book> getBook(int id) {
    return bookDataSource.getBook(id);
  }

  @override
  Stream<List<Uint8List?>> getPages(Book book) async* {
    final session = await localStorageService.getBookSession(book.path);
    final images = session.book.files.images;
    int i = book.currentPage - 1;
    int j = i + 1;
    final List<Uint8List?> pages = List.filled(book.pageCount, null);
    while (i >= 0 || j < images.length) {
      if (i >= 0) {
        pages[i] = await session.loadResource(images[i].path);
        i--;
      }
      if (j < images.length) {
        pages[j] = await session.loadResource(images[j].path);
        j++;
      }
      yield pages;
    }
  }

  @override
  Future<void> setCurrentPage(int id, int currentPage) async {
    await bookDataSource.setCurrentPage(id, currentPage);
  }

  @override
  Future<void> setReadingStatus(int id, int status) async {
    await bookDataSource.setReadingStatus(id, status);
  }
}
