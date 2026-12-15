import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/services/local_storage_service.dart';
import '../../shared/providers.dart';
import 'data/repositories/book_repository_impl.dart';
import 'domain/repositories/book_repository.dart';

part 'providers.g.dart';

@riverpod
BookRepository bookRepository(Ref ref) {
  return BookRepositoryImpl(
    ref.watch(bookDataSourceProvider),
    ref.watch(localStorageServiceProvider),
  );
}
