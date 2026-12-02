import 'package:drift/drift.dart';

import '../../../../../../core/database/database.dart';
import '../../../../../../utils/result.dart';
import '../../../models/server_model.dart';
import '../tables/server_table.dart';

part 'server_dao.g.dart';

@DriftAccessor(tables: [Servers])
class ServerDao extends DatabaseAccessor<Database> with _$ServerDaoMixin {
  ServerDao(super.attachedDatabase);

  Future<Result<ServerModel>> addServer(ServersCompanion server) async {
    try {
      return Result.ok(await into(servers).insertReturning(server));
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<Stream<List<ServerModel>>>> watchAllServers() async {
    try {
      return Result.ok(select(servers).watch());
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
