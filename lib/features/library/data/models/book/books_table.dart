import 'package:drift/drift.dart';

import '../folder/folders_table.dart';
import 'book_model.dart';

@UseRowClass(BookModel)
class Books extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get cover => text().nullable()();
  DateTimeColumn get dateAdded => dateTime().withDefault(currentDateAndTime)();
  IntColumn get folderId =>
      integer().references(Folders, #id, onDelete: .cascade)();
  DateTimeColumn get lastModified => dateTime().nullable()();
  DateTimeColumn get lastRead => dateTime().nullable()();
  TextColumn get path => text().unique()();
  TextColumn get series => text().nullable()();
  IntColumn get status => integer().withDefault(const Constant(0))();
  TextColumn get title => text()();
}
