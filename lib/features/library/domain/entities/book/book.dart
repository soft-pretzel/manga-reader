import 'package:freezed_annotation/freezed_annotation.dart';

import '../library_item/library_item.dart';

part 'book.freezed.dart';

@freezed
abstract class Book extends LibraryItem with _$Book {
  const Book._();

  const factory Book({
    int? id,
    required DateTime dateAdded,
    DateTime? lastModified,
    DateTime? lastRead,
    required int parentId,
    required String path,
    String? series,
    required ReadingStatus status,
    required String title,
  }) = _Book;
}

enum ReadingStatus { unread, inProgress, finished }
