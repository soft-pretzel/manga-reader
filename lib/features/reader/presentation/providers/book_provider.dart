import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/enums/reading_status.dart';
import '../../../../shared/domain/entities/book.dart';
import '../../domain/use_cases/book_get_pages_use_case.dart';
import '../../domain/use_cases/book_get_use_case.dart';
import '../../domain/use_cases/book_set_current_page_use_case.dart';
import '../../domain/use_cases/book_set_reading_status_use_case.dart';
import '../../providers.dart';

part 'book_provider.g.dart';

@riverpod
Future<Book> book(Ref ref, int id) {
  return BookGetUseCase(ref.watch(bookRepositoryProvider))(id);
}

@riverpod
class MenuVisible extends _$MenuVisible {
  @override
  bool build() => false;
}

@riverpod
Stream<List<Uint8List?>> pages(Ref ref, Book book) {
  return BookGetPagesUseCase(ref.watch(bookRepositoryProvider))(book);
}

@riverpod
Future<void> setCurrentPage(Ref ref, int id, int currentPage) {
  return BookSetCurrentPageUseCase(ref.watch(bookRepositoryProvider))(
    id,
    currentPage,
  );
}

@riverpod
Future<void> setReadingStatus(Ref ref, int id, ReadingStatus status) {
  return BookSetReadingStatusUseCase(ref.watch(bookRepositoryProvider))(
    id,
    status,
  );
}

@riverpod
class Scrollable extends _$Scrollable {
  @override
  bool build() => true;

  void setFalse() => state = false;

  void setTrue() => state = true;
}
