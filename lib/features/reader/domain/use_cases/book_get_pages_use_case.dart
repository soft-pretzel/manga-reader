import 'dart:typed_data';

import '../../../../shared/domain/entities/book.dart';
import '../repositories/book_repository.dart';

class BookGetPagesUseCase {
  final BookRepository repository;

  const BookGetPagesUseCase(this.repository);

  Stream<List<Uint8List?>> call(Book book) {
    return repository.getPages(book);
  }
}
