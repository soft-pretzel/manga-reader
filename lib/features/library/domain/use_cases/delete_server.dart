import '../repositories/server_repository.dart';

class DeleteServer {
  final ServerRepository repository;

  const DeleteServer(this.repository);

  Future<int> call(int id) {
    return repository.deleteServer(id);
  }
}
