import 'package:drift/drift.dart';

import 'folder_model.dart';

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
