import '../../../../core/database/database.dart';
import '../../domain/entities/server.dart';
import '../models/server_model.dart';

class ServerDataSource {
  final Database database;

  const ServerDataSource(this.database);

  Future<ServerModel> addServer(ServersCompanion server) async {
    return await database.into(database.servers).insertReturning(server);
  }

  Future<int> deleteServer(int id) async {
    return await (database.delete(
      database.servers,
    )..where((server) => server.id.equals(id))).go();
  }

  Stream<List<Server>> watchAllServers() {
    return database
        .select(database.servers)
        .map((model) => model.toEntity())
        .watch();
  }
}
