import 'package:drift/drift.dart';

import '../../../../core/database/database.dart';
import '../../../../core/enums/server_type.dart';
import '../../domain/entities/server.dart';
import '../../domain/repositories/server_repository.dart';
import '../data_sources/server_data_source.dart';

class ServerRepositoryImpl implements ServerRepository {
  final ServerDataSource dao;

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
}
