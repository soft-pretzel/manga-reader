import '../../../../core/services/local_storage_service.dart';
import '../../domain/repositories/book_repository.dart';
import '../../../../shared/data/data_sources/book_data_source.dart';

class BookRepositoryImpl implements BookRepository {
  final BookDataSource bookDataSource;
  final LocalStorageService localStorageService;

  const BookRepositoryImpl(this.bookDataSource, this.localStorageService);

  // @override
  // Future<String> getBookCover(Book book) async {
  //   final cover = await localStorageService.saveBookCover(book);
  //   if (book.cover == null) {
  //     return await bookDataSource.getBookCover(book);
  //   } else if (!File(book.cover!).existsSync()) {
  //     return await bookDataSource.getBookCover(book);
  //   } else {
  //     return book.cover!;
  //   }
  // }
}
