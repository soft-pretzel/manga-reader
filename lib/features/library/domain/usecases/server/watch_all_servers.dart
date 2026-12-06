import '../../entities/server/server.dart';
import '../../repositories/server_repository.dart';

class WatchAllServers {
  final ServerRepository repository;

  const WatchAllServers(this.repository);

  Stream<List<Server>> call() {
    return repository.watchAllServers();
  }
}
