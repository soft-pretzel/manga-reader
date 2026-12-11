import '../repositories/server_repository.dart';

class ServerDeleteUseCase {
  final ServerRepository repository;

  const ServerDeleteUseCase(this.repository);

  Future<int> call(int id) async {
    return await repository.deleteServer(id);
  }
}
