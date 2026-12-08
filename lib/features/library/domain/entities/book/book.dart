import 'package:freezed_annotation/freezed_annotation.dart';

import '../library_item/library_item.dart';

part 'book.freezed.dart';

@freezed
class Book extends LibraryItem with _$Book {
  final int? id;
  final String? cover;
  final DateTime dateAdded;
  final int folderId;
  final DateTime? lastModified;
  final DateTime? lastRead;
  final String path;
  final String? series;
  final ReadingStatus status;
  final String title;

  const Book({
    this.id,
    this.cover,
    required this.dateAdded,
    required this.folderId,
    this.lastModified,
    this.lastRead,
    required this.path,
    this.series,
    required this.status,
    required this.title,
  });
}

enum ReadingStatus { unread, inProgress, finished }
