import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums/reading_status.dart';
import 'library_item.dart';

part 'book.freezed.dart';

@freezed
abstract class Book extends LibraryItem with _$Book {
  const Book._();

  const factory Book({
    required int id,
    String? cover,
    required int currentPage,
    required DateTime dateAdded,
    required int folderId,
    required DateTime lastModified,
    DateTime? lastRead,
    required int pageCount,
    required String path,
    required String series,
    required ReadingStatus status,
    required String title,
  }) = _Book;
}
