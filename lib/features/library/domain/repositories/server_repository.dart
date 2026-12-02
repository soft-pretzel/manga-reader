import '../../../../utils/result.dart';
import '../entities/server_entity.dart';

abstract class ServerRepository {
  Future<Result<ServerEntity>> addServer({
    String? apiKey,
    required String name,
    String? password,
    required ServerType type,
    required String url,
    String? username,
  });
  // Future<Result<void>> deleteServer(int id);
  // Future<Result<ServerEntity>> getServer(int id);
  // Future<Result<void>> updateServer(ServerEntity server);
  Future<Result<Stream<List<ServerEntity>>>> watchAllServers();
}
