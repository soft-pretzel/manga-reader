import '../../repositories/server_repository.dart';

class DeleteServerUseCase {
  final ServerRepository repository;

  const DeleteServerUseCase(this.repository);

  Future<int> call(int id) async {
    return await repository.deleteServer(id);
  }
}
