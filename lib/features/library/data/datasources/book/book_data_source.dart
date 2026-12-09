import 'dart:io';
import 'dart:isolate';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:saf_stream/saf_stream.dart';
import 'package:saf_util/saf_util.dart';
import 'package:unseal/unseal.dart' show BookSession;

import '../../../../../core/database/database.dart';
import '../../../domain/entities/book/book.dart';
import '../../../presentation/providers/folder/folder_providers.dart';
import '../../models/book/book_model.dart';
import '../../models/book/books_table.dart';

class BookDataSource {
  final Database database;

  const BookDataSource(this.database);

  Future<BookModel?> addBook({
    required int folderId,
    required DateTime lastModified,
    required String path,
    required String series,
    required String title,
  }) async {
    return await database
        .into(database.books)
        .insertReturningOrNull(
          BooksCompanion.insert(
            folderId: folderId,
            lastModified: lastModified,
            path: path,
            series: series,
            title: title,
          ),
          mode: .insertOrIgnore,
        );
  }

  Future<int> deleteBook(int id) async {
    return await (database.delete(
      database.books,
    )..where((book) => book.id.equals(id))).go();
  }

  Future<List<Book>> getBooksByFolderId(int folderId) async {
    final query = database.select(database.books)
      ..where((book) => book.folderId.equals(folderId));
    return query.map((model) => model.toEntity()).get();
  }

  Future<int> updateBook(BooksCompanion entity) async {
    return (database.update(
      database.books,
    )..where((book) => book.id.equals(entity.id.value))).write(entity);
  }

  Future<int> updateBookCover(int id, Future<String> cover) async {
    return (database.update(database.books)
          ..where((book) => book.id.equals(id)))
        .write(BooksCompanion(cover: Value(await cover)));
  }

  Stream<List<Book>> watchBooksByFolderId(int folderId) {
    return (database.select(database.books)
          ..where((book) => book.folderId.equals(folderId)))
        .map((model) => model.toEntity())
        .watch();
  }
}
