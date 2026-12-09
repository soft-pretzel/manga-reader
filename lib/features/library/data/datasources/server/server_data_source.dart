import 'package:drift/drift.dart';

import '../../../../../core/database/database.dart';
import '../../../domain/entities/server/server.dart';
import '../../models/server/server_model.dart';
import '../../models/server/servers_table.dart';

part 'server_data_source.g.dart';

@DriftAccessor(tables: [Servers])
class ServerDataSource extends DatabaseAccessor<Database>
    with _$ServerDataSourceMixin {
  ServerDataSource(super.attachedDatabase);

  Future<ServerModel> addServer(ServersCompanion server) async {
    return await into(servers).insertReturning(server);
  }

  Future<int> deleteServer(int id) async {
    return await (delete(
      servers,
    )..where((server) => server.id.equals(id))).go();
  }

  Stream<List<Server>> watchAllServers() {
    return select(servers).map((model) => model.toEntity()).watch();
  }
}
