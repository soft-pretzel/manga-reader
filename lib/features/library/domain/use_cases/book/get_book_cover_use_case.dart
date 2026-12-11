import '../../repositories/book_repository.dart';

class GetBookCoverUseCase {
  final BookRepository repository;

  const GetBookCoverUseCase(this.repository);

  // Future<String> call(Book book) async {
  //   return await repository.getBookCover(book);
  // }
}
