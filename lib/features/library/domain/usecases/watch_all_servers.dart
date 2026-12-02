import '../../../../utils/result.dart';
import '../entities/server_entity.dart';
import '../repositories/server_repository.dart';

class WatchAllServers {
  final ServerRepository repository;

  const WatchAllServers(this.repository);

  Future<Result<Stream<List<ServerEntity>>>> call() async {
    return await repository.watchAllServers();
  }
}
