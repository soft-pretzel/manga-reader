import 'package:drift/drift.dart';

import '../../../../../core/database/database.dart';
import '../../models/server/server_model.dart';
import '../../models/server/servers_table.dart';

part 'server_dao.g.dart';

@DriftAccessor(tables: [Servers])
class ServerDao extends DatabaseAccessor<Database> with _$ServerDaoMixin {
  ServerDao(super.attachedDatabase);

  Future<ServerModel> addServer(ServersCompanion server) async {
    return await into(servers).insertReturning(server);
  }

  Future<int> deleteServer(int id) async {
    return await (delete(
      servers,
    )..where((server) => server.id.equals(id))).go();
  }

  Stream<List<ServerModel>> watchAllServers() {
    return select(servers).watch();
  }
}
