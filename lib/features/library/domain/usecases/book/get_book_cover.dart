import '../../entities/book/book.dart';
import '../../repositories/book_repository.dart';

class GetBookCover {
  final BookRepository repository;

  const GetBookCover(this.repository);

  // Future<String> call(Book book) async {
  //   return await repository.getBookCover(book);
  // }
}
