import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../core/providers/database_provider.dart';
import '../../../data/datasources/book/book_data_source.dart';
import '../../../data/repositories/book_repository_impl.dart';
import '../../../domain/entities/book/book.dart';
import '../../../domain/repositories/book_repository.dart';
import '../../../domain/usecases/book/get_book_cover.dart';

part 'book_providers.g.dart';

// @riverpod
// Future<String> bookCover(Ref ref, Book book) async {
//   return GetBookCover(ref.watch(bookRepositoryProvider))(book);
// }

@riverpod
BookDataSource bookDataSource(Ref ref) {
  return BookDataSource(ref.watch(databaseProvider));
}

// @riverpod
// BookRepository bookRepository(Ref ref) {
//   return BookRepositoryImpl(ref.watch(bookDataSourceProvider));
// }
