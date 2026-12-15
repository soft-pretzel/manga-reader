import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums/reading_status.dart';
import '../../domain/entities/book.dart';

part 'book_model.freezed.dart';

@freezed
abstract class BookModel with _$BookModel {
  const BookModel._();

  const factory BookModel({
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
    required int status,
    required String title,
  }) = _BookModel;

  Book toEntity() => Book(
    id: id,
    cover: cover,
    currentPage: currentPage,
    dateAdded: dateAdded,
    folderId: folderId,
    lastModified: lastModified,
    lastRead: lastRead,
    pageCount: pageCount,
    path: path,
    series: series,
    status: ReadingStatus.values[status],
    title: title,
  );

  factory BookModel.fromEntity(Book entity) => BookModel(
    id: entity.id,
    cover: entity.cover,
    currentPage: entity.currentPage,
    dateAdded: entity.dateAdded,
    folderId: entity.folderId,
    lastModified: entity.lastModified,
    lastRead: entity.lastRead,
    pageCount: entity.pageCount,
    path: entity.path,
    series: entity.series,
    status: entity.status.index,
    title: entity.title,
  );
}
