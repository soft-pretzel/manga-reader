import '../../../../core/enums/server_type.dart';
import '../entities/server.dart';
import '../repositories/server_repository.dart';

class ServerAddUseCase {
  final ServerRepository repository;

  const ServerAddUseCase(this.repository);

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
