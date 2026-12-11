import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums/reading_status.dart';
import 'library_item.dart';

part 'book.freezed.dart';

@freezed
abstract class Book extends LibraryItem with _$Book {
  const Book._();

  const factory Book({
    int? id,
    String? cover,
    required DateTime dateAdded,
    required int folderId,
    DateTime? lastModified,
    DateTime? lastRead,
    List<String>? pages,
    required String path,
    String? series,
    required ReadingStatus status,
    required String title,
  }) = _Book;
}
