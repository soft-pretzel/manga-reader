import 'package:drift/drift.dart';

import '../../models/server/server.dart';

@UseRowClass(Server)
class Servers extends Table with AutoIncrementingPrimaryKey {
  TextColumn get apiKey => text().nullable()();
  DateTimeColumn get dateAdded => dateTime().withDefault(currentDateAndTime)();
  TextColumn get name => text()();
  TextColumn get password => text().nullable()();
  IntColumn get type => intEnum<ServerType>()();
  TextColumn get url => text()();
  TextColumn get username => text().nullable()();
}

mixin AutoIncrementingPrimaryKey on Table {
  IntColumn get id => integer().autoIncrement()();
}
