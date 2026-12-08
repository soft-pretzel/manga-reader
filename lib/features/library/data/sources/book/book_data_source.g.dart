// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_data_source.dart';

// ignore_for_file: type=lint
mixin _$BookDataSourceMixin on DatabaseAccessor<Database> {
  $FoldersTable get folders => attachedDatabase.folders;
  $BooksTable get books => attachedDatabase.books;
  BookDataSourceManager get managers => BookDataSourceManager(this);
}

class BookDataSourceManager {
  final _$BookDataSourceMixin _db;
  BookDataSourceManager(this._db);
  $$FoldersTableTableManager get folders =>
      $$FoldersTableTableManager(_db.attachedDatabase, _db.folders);
  $$BooksTableTableManager get books =>
      $$BooksTableTableManager(_db.attachedDatabase, _db.books);
}
