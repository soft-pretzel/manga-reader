import 'package:drift/drift.dart';

import '../../utils/result.dart';
import '../models/server/server.dart';
import '../services/database/database.dart';

class ServerRepository {
  ServerRepository({required this._database});

  final Database _database;

  Future<Result<Server>> addServer({
    String? apiKey,
    String? name,
    String? password,
    required ServerType type,
    required String url,
    String? username,
  }) async {
    try {
      if (name == null) {
        switch (type) {
          case .kavita:
            name = 'Kavita';
          case .opds:
            name = "OPDS";
          case .stump:
            name = "Stump";
        }
        final serversOfThisType = await (_database.select(
          _database.servers,
        )..where((server) => server.type.equals(type.index))).get();
        if (serversOfThisType.isNotEmpty) {
          name = '$name ${serversOfThisType.length + 1}';
        }
      }
      final entry = ServersCompanion(
        apiKey: Value.absentIfNull(apiKey),
        name: Value(name),
        password: Value.absentIfNull(password),
        type: Value(type),
        url: Value(url),
        username: Value.absentIfNull(username),
      );
      return Result.ok(
        await _database.into(_database.servers).insertReturning(entry),
      );
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<void>> deleteServer(int id) async {
    try {
      await (_database.delete(
        _database.servers,
      )..where((server) => server.id.equals(id))).go();
      return const Result.ok(null);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<List<Server>>> getAllServers() async {
    try {
      return Result.ok(await _database.select(_database.servers).get());
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<Server>> getServer(int id) async {
    try {
      return Result.ok(
        await (_database.select(
          _database.servers,
        )..where((server) => server.id.equals(id))).getSingle(),
      );
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<Server>> updateServer({
    required int id,
    String? apiKey,
    String? name,
    String? password,
    ServerType? type,
    String? url,
    String? username,
  }) async {
    try {
      final entry = ServersCompanion(
        apiKey: Value.absentIfNull(apiKey),
        name: Value.absentIfNull(name),
        password: Value.absentIfNull(password),
        type: Value.absentIfNull(type),
        url: Value.absentIfNull(url),
        username: Value.absentIfNull(username),
      );
      return Result.ok(
        (await (_database.update(
              _database.servers,
            )..where((server) => server.id.equals(id))).writeReturning(entry))
            .single,
      );
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<Stream<List<Server>>>> watchAllServers() async {
    try {
      return Result.ok(_database.select(_database.servers).watch());
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<Stream<Server>>> watchServer(int id) async {
    try {
      return Result.ok(
        (_database.select(
          _database.servers,
        )..where((server) => server.id.equals(id))).watchSingle(),
      );
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
