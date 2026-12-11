import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums/reading_status.dart';
import '../../domain/entities/book.dart';

part 'book_model.freezed.dart';

@freezed
abstract class BookModel with _$BookModel {
  const BookModel._();

  const factory BookModel({
    int? id,
    String? cover,
    required DateTime dateAdded,
    required int folderId,
    DateTime? lastModified,
    DateTime? lastRead,
    required String path,
    String? series,
    required int status,
    required String title,
  }) = _BookModel;

  Book toEntity() => Book(
    id: id,
    cover: cover,
    dateAdded: dateAdded,
    folderId: folderId,
    lastModified: lastModified,
    lastRead: lastRead,
    path: path,
    series: series,
    status: ReadingStatus.values[status],
    title: title,
  );

  factory BookModel.fromEntity(Book entity) => BookModel(
    id: entity.id,
    cover: entity.cover,
    dateAdded: entity.dateAdded,
    folderId: entity.folderId,
    lastModified: entity.lastModified,
    lastRead: entity.lastRead,
    path: entity.path,
    series: entity.series,
    status: entity.status.index,
    title: entity.title,
  );
}
