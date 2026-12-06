import 'package:drift/drift.dart';

import 'book_model.dart';

@UseRowClass(BookModel)
class Books extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get dateAdded => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get lastModified => dateTime().nullable()();
  DateTimeColumn get lastRead => dateTime().nullable()();
  IntColumn get parentId => integer()();
  TextColumn get path => text()();
  TextColumn get series => text().nullable()();
  IntColumn get status => integer()();
  TextColumn get title => text()();
}
