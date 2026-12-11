import '../../entities/server/server.dart';
import '../../repositories/server_repository.dart';

class AddServerUseCase {
  final ServerRepository repository;

  const AddServerUseCase(this.repository);

  Future<Server> call({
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
