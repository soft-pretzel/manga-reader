import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/enums/server_type.dart';
import '../../../../core/providers/database_provider.dart';
import '../../data/data_sources/server_data_source.dart';
import '../../data/repositories/server_repository_impl.dart';
import '../../domain/entities/server.dart';
import '../../domain/repositories/server_repository.dart';
import '../../domain/use_cases/server_add_use_case.dart';
import '../../domain/use_cases/server_delete_use_case.dart';

part 'server_providers.g.dart';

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
  return ServerAddUseCase(ref.watch(serverRepositoryProvider))(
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
  return ServerDeleteUseCase(ref.watch(serverRepositoryProvider))(id);
}

@riverpod
ServerDataSource serverDataSource(Ref ref) {
  return ServerDataSource(ref.watch(databaseProvider));
}

@riverpod
ServerRepository serverRepository(Ref ref) {
  return ServerRepositoryImpl(ref.watch(serverDataSourceProvider));
}
