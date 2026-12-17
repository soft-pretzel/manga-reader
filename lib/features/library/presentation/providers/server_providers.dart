import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/enums/server_type.dart';
import '../../domain/entities/server.dart';
import '../../domain/use_cases/add_server.dart';
import '../../domain/use_cases/delete_server.dart';
import '../../providers.dart';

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
