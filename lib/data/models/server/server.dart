import 'package:freezed_annotation/freezed_annotation.dart';

part 'server.freezed.dart';
part 'server.g.dart';

@freezed
abstract class Server with _$Server {
  const factory Server({
    required String id,
    String? apiKey,
    required DateTime dateAdded,
    required String name,
    String? password,
    required ServerType serverType,
    required String url,
    String? username,
  }) = _Server;

  factory Server.fromJson(Map<String, Object?> json) => _$ServerFromJson(json);
}

enum ServerType { kavita, opds, stump }
