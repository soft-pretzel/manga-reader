import '../../../../utils/result.dart';
import '../entities/server_entity.dart';
import '../repositories/server_repository.dart';

class AddServer {
  final ServerRepository repository;

  const AddServer(this.repository);

  Future<Result<ServerEntity>> call({
    String? apiKey,
    required String name,
    String? password,
    required ServerType type,
    required String url,
    String? username,
  }) async {
    return await repository.addServer(
      apiKey: apiKey,
      name: name,
      password: password,
      type: type,
      url: url,
      username: username,
    );
  }
}
