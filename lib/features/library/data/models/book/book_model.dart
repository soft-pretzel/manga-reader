import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/book/book.dart';

part 'book_model.freezed.dart';

@freezed
abstract class BookModel with _$BookModel {
  const BookModel._();

  const factory BookModel({
    int? id,
    required DateTime dateAdded,
    DateTime? lastModified,
    DateTime? lastRead,
    required int parentId,
    required String path,
    String? series,
    required int status,
    required String title,
  }) = _BookModel;

  Book toEntity() => Book(
    id: id,
    dateAdded: dateAdded,
    lastModified: lastModified,
    lastRead: lastRead,
    parentId: parentId,
    path: path,
    series: series,
    status: ReadingStatus.values[status],
    title: title,
  );

  factory BookModel.fromEntity(Book entity) => BookModel(
    id: entity.id,
    dateAdded: entity.dateAdded,
    lastModified: entity.lastModified,
    lastRead: entity.lastRead,
    parentId: entity.parentId,
    path: entity.path,
    series: entity.series,
    status: entity.status.index,
    title: entity.title,
  );
}
