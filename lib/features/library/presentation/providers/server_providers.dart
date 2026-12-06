import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/providers.dart';
import '../../data/repositories/server_repository_impl.dart';
import '../../data/sources/database/daos/server_dao.dart';
import '../../domain/entities/server.dart';
import '../../domain/repositories/server_repository.dart';
import '../../domain/usecases/server/add_server.dart';
import '../../domain/usecases/server/delete_server.dart';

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
