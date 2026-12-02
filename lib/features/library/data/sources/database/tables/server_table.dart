import 'package:drift/drift.dart';

import '../../../models/server_model.dart';

@UseRowClass(ServerModel)
class Servers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get apiKey => text().nullable()();
  DateTimeColumn get dateAdded => dateTime().withDefault(currentDateAndTime)();
  TextColumn get name => text()();
  TextColumn get password => text().nullable()();
  IntColumn get type => integer()();
  TextColumn get url => text()();
  TextColumn get username => text().nullable()();
}
