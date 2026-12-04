import 'package:drift/drift.dart';

import '../../../../core/database/database.dart';
import '../../domain/entities/server.dart';
import '../../domain/repositories/server_repository.dart';
import '../sources/database/daos/server_dao.dart';

class ServerRepositoryImpl implements ServerRepository {
  final ServerDao dao;

  const ServerRepositoryImpl(this.dao);

  @override
  Future<Server> addServer({
    String? apiKey,
    required String name,
    String? password,
    required ServerType type,
    required String url,
    String? username,
  }) async {
    final model = await dao.addServer(
      ServersCompanion.insert(
        apiKey: Value.absentIfNull(apiKey),
        name: name,
        password: Value.absentIfNull(password),
        type: type.index,
        url: url,
        username: Value.absentIfNull(username),
      ),
    );
    return model.toEntity();
  }

  @override
  Future<int> deleteServer(int id) async {
    return await dao.deleteServer(id);
  }

  @override
  Stream<List<Server>> watchAllServers() {
    return dao.watchAllServers().map(
      (list) => list.map((model) => model.toEntity()).toList(),
    );
  }
}
