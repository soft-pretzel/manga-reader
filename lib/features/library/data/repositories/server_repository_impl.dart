import 'package:drift/drift.dart';

import '../../../../core/database/database.dart';
import '../../../../utils/result.dart';
import '../../domain/entities/server_entity.dart';
import '../../domain/repositories/server_repository.dart';
import '../sources/database/daos/server_dao.dart';

class ServerRepositoryImpl implements ServerRepository {
  final ServerDao dao;

  const ServerRepositoryImpl(this.dao);

  @override
  Future<Result<ServerEntity>> addServer({
    String? apiKey,
    required String name,
    String? password,
    required ServerType type,
    required String url,
    String? username,
  }) async {
    final result = await dao.addServer(
      ServersCompanion.insert(
        apiKey: Value.absentIfNull(apiKey),
        name: name,
        password: Value.absentIfNull(password),
        type: type.index,
        url: url,
        username: Value.absentIfNull(username),
      ),
    );
    switch (result) {
      case Ok():
        return Result.ok(result.value.toEntity());
      case Error():
        return Result.error(result.error);
    }
  }

  @override
  Future<Result<Stream<List<ServerEntity>>>> watchAllServers() async {
    final result = await dao.watchAllServers();
    switch (result) {
      case Ok():
        return Result.ok(
          result.value.map(
            (list) => list.map((model) => model.toEntity()).toList(),
          ),
        );
      case Error():
        return Result.error(result.error);
    }
  }
}
