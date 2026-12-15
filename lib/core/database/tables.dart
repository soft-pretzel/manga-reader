import 'package:drift/drift.dart';

import '../../features/library/data/models/folder_model.dart';
import '../../features/library/data/models/server_model.dart';
import '../../shared/data/models/book_model.dart';

@UseRowClass(BookModel)
class Books extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get cover => text().nullable()();
  IntColumn get currentPage => integer().withDefault(const Constant(1))();
  DateTimeColumn get dateAdded => dateTime().withDefault(currentDateAndTime)();
  IntColumn get folderId =>
      integer().references(Folders, #id, onDelete: .cascade)();
  DateTimeColumn get lastModified => dateTime()();
  DateTimeColumn get lastRead => dateTime().nullable()();
  IntColumn get pageCount => integer()();
  TextColumn get path => text().unique()();
  TextColumn get series => text()();
  IntColumn get status => integer().withDefault(const Constant(0))();
  TextColumn get title => text()();
}

@UseRowClass(FolderModel)
class Folders extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get dateAdded => dateTime().withDefault(currentDateAndTime)();
  IntColumn get itemCount => integer()();
  DateTimeColumn get lastModified => dateTime()();
  TextColumn get name => text()();
  IntColumn get parentId =>
      integer().nullable().references(Folders, #id, onDelete: .cascade)();
  TextColumn get path => text().unique()();
}

@UseRowClass(ServerModel)
class Servers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get apiKey => text().nullable()();
  DateTimeColumn get dateAdded => dateTime().withDefault(currentDateAndTime)();
  TextColumn get name => text()();
  TextColumn get password => text().nullable()();
  IntColumn get type => integer()();
  TextColumn get url => text().unique()();
  TextColumn get username => text().nullable()();
}
