// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'folder_data_source.dart';

// ignore_for_file: type=lint
mixin _$FolderDataSourceMixin on DatabaseAccessor<Database> {
  $FoldersTable get folders => attachedDatabase.folders;
  FolderDataSourceManager get managers => FolderDataSourceManager(this);
}

class FolderDataSourceManager {
  final _$FolderDataSourceMixin _db;
  FolderDataSourceManager(this._db);
  $$FoldersTableTableManager get folders =>
      $$FoldersTableTableManager(_db.attachedDatabase, _db.folders);
}
