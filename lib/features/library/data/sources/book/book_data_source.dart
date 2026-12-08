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
import '../../models/book/book_model.dart';
import '../../models/book/books_table.dart';

part 'book_data_source.g.dart';

@DriftAccessor(tables: [Books])
class BookDataSource extends DatabaseAccessor<Database>
    with _$BookDataSourceMixin {
  BookDataSource(super.attachedDatabase);

  Future<BookModel> addBook(int folderId, String path) async {
    return into(books).insertReturning(
      BooksCompanion.insert(
        folderId: folderId,
        path: path,
        title: await getBookTitle(path),
      ),
    );
  }

  Future<int> deleteBook(int id) async {
    return await (delete(books)..where((book) => book.id.equals(id))).go();
  }

  Future<String> getBookCover(Book book) async {
    final token = RootIsolateToken.instance;
    final cover = await Isolate.run(() async {
      BackgroundIsolateBinaryMessenger.ensureInitialized(token!);
      final cache = Directory(
        '${(await getApplicationCacheDirectory()).path}${Platform.pathSeparator}covers',
      );
      cache.createSync(recursive: true);
      final session = Platform.isAndroid
          ? await BookSession.open(await SafStream().readFileBytes(book.path))
          : await BookSession.openFile(book.path);
      final cover = session.book.metadata.cover!;
      session.dispose();
      final file = File(
        '${cache.path}${Platform.pathSeparator}${book.id}.${cover.fileExtension}',
      );
      return (await file.writeAsBytes(cover.bytes)).path;
    });
    await (update(books)..where((b) => b.id.equals(book.id!))).writeReturning(
      BooksCompanion(cover: Value(cover)),
    );
    return cover;
  }

  Future<List<Book>> getBooksByFolderId(int folderId) async {
    final query = select(books)
      ..where((book) => book.folderId.equals(folderId));
    return query.map((model) => model.toEntity()).get();
  }

  Future<String> getBookTitle(String path) async {
    String fileName;
    if (Platform.isAndroid) {
      fileName = (await SafUtil().stat(path, false))!.name.split('.').first;
    } else {
      fileName = File(path).uri.pathSegments.last;
    }
    return fileName;
  }

  Future<int> updateBook(BooksCompanion entity) async {
    return (update(
      books,
    )..where((book) => book.id.equals(entity.id.value))).write(entity);
  }

  Stream<List<Book>> watchBooksByFolderId(int folderId) {
    return (select(books)..where((book) => book.folderId.equals(folderId)))
        .map((model) => model.toEntity())
        .watch();
  }
}
