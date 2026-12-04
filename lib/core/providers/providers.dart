import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/library/data/repositories/server_repository_impl.dart';
import '../../features/library/data/sources/database/daos/server_dao.dart';
import '../../features/library/domain/entities/server.dart';
import '../../features/library/domain/repositories/server_repository.dart';
import '../../features/library/domain/usecases/add_server.dart';
import '../../features/library/domain/usecases/delete_server.dart';
import '../../features/library/domain/usecases/watch_all_servers.dart';
import '../database/database.dart';

part 'providers.g.dart';

@riverpod
Database database(Ref ref) {
  final db = Database();
  ref.onDispose(db.close);
  return db;
}

@riverpod
ServerDao serverDao(Ref ref) {
  return ServerDao(ref.watch(databaseProvider));
}

@riverpod
ServerRepository serverRepository(Ref ref) {
  return ServerRepositoryImpl(ref.watch(serverDaoProvider)) as ServerRepository;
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
  return AddServer(ref.watch(serverRepositoryProvider))(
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
  return DeleteServer(ref.watch(serverRepositoryProvider))(id);
}

@riverpod
Stream<List<Server>> watchAllServers(Ref ref) {
  return WatchAllServers(ref.watch(serverRepositoryProvider))();
}
