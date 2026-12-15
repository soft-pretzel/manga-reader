import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/database/database.dart';
import '../../shared/data/data_sources/book_data_source.dart';

part 'providers.g.dart';

@riverpod
BookDataSource bookDataSource(Ref ref) {
  return BookDataSource(ref.watch(databaseProvider));
}
