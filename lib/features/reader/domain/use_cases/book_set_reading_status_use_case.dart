import '../../../../core/enums/reading_status.dart';
import '../repositories/book_repository.dart';

class BookSetReadingStatusUseCase {
  final BookRepository repository;

  const BookSetReadingStatusUseCase(this.repository);

  Future<void> call(int id, ReadingStatus status) {
    return repository.setReadingStatus(id, status.index);
  }
}
