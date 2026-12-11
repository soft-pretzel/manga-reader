import '../../../../core/enums/server_type.dart';
import '../entities/server.dart';

abstract class ServerRepository {
  Future<Server> addServer({
    String? apiKey,
    required String name,
    String? password,
    required ServerType type,
    required String url,
    String? username,
  });
  Future<int> deleteServer(int id);
}
