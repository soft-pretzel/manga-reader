import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/database_provider.dart';
import '../../../../shared/data/data_sources/book_data_source.dart';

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
