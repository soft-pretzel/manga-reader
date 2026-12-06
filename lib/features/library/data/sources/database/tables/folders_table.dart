import 'package:drift/drift.dart';

import '../../../models/folder_model.dart';

@UseRowClass(FolderModel)
class Folders extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get lastModified => dateTime().nullable()();
  DateTimeColumn get dateAdded => dateTime().withDefault(currentDateAndTime)();
  IntColumn get parentId => integer().nullable()();
  TextColumn get path => text()();
  TextColumn get name => text()();
}
