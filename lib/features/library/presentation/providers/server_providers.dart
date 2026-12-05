import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/providers.dart';
import '../../data/repositories/server_repository_impl.dart';
import '../../data/sources/database/daos/server_dao.dart';
import '../../domain/entities/server.dart';
import '../../domain/repositories/server_repository.dart';
import '../../domain/usecases/add_server.dart';
import '../../domain/usecases/delete_server.dart';
import '../../domain/usecases/watch_all_servers.dart';

part 'server_providers.g.dart';

@riverpod
ServerDao serverDao(Ref ref) {
  final database = ref.watch(databaseProvider);
  return ServerDao(database);
}

@riverpod
ServerRepository serverRepository(Ref ref) {
  final serverDao = ref.watch(serverDaoProvider);
  return ServerRepositoryImpl(serverDao);
}

@riverpod
Future<Server> addServer(
  Ref ref, {
  String? apiKey,
  required String name,
  String? password,
  required ServerType type,
  required String url,
  String? username,
}) {
  final serverRepository = ref.watch(serverRepositoryProvider);
  final addServer = AddServer(serverRepository);
  return addServer(
    apiKey: apiKey,
    name: name,
    password: password,
    type: type,
    url: url,
    username: username,
  );
}

@riverpod
Future<int> deleteServer(Ref ref, int id) {
  final serverRepository = ref.watch(serverRepositoryProvider);
  final deleteServer = DeleteServer(serverRepository);
  return deleteServer(id);
}

@riverpod
Stream<List<Server>> watchAllServers(Ref ref) {
  final serverRepository = ref.watch(serverRepositoryProvider);
  final watchAllServers = WatchAllServers(serverRepository);
  return watchAllServers();
}
