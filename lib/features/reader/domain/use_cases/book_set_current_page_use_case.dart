import '../repositories/book_repository.dart';

class BookSetCurrentPageUseCase {
  final BookRepository repository;

  const BookSetCurrentPageUseCase(this.repository);

  Future<void> call(int id, int currentPage) {
    return repository.setCurrentPage(id, currentPage);
  }
}
