import 'package:signals/signals_flutter.dart';

import '../../../utils/result.dart';
import '../domain/entities/server_entity.dart';
import '../domain/usecases/add_server.dart';
import '../domain/usecases/watch_all_servers.dart';

class LibraryViewModel {
  final AddServer _addServer;
  final WatchAllServers _watchAllServers;

  LibraryViewModel({required this._addServer, required this._watchAllServers}) {
    load();
  }

  late final _connectServers = connect(_servers);
  final _servers = listSignal<ServerEntity>([]);

  ListSignal<ServerEntity> get servers => _servers;

  Future<Result<void>> addServer() async {
    // try {
    return await _addServer(
      name: 'Test',
      type: .kavita,
      url: 'https://example.com',
    );
    //   return const Result.ok(null);
    // } on Exception catch (e) {
    //   return Result.error(e);
    // }
  }

  Future<Result<void>> load() async {
    try {
      final result = await _watchAllServers();
      switch (result) {
        case Ok():
          _connectServers << result.value;
          return const Result.ok(null);
        case Error():
          return Result.error(result.error);
      }
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
