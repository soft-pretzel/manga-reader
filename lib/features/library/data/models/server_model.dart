import '../../domain/entities/server_entity.dart';

class ServerModel {
  final int? id;
  final String? apiKey;
  final DateTime dateAdded;
  final String name;
  final String? password;
  final int type;
  final String url;
  final String? username;

  const ServerModel({
    this.id,
    this.apiKey,
    required this.dateAdded,
    required this.name,
    this.password,
    required this.type,
    required this.url,
    this.username,
  });

  ServerEntity toEntity() => ServerEntity(
    id: id,
    apiKey: apiKey,
    dateAdded: dateAdded,
    name: name,
    password: password,
    type: ServerType.values[type],
    url: url,
    username: username,
  );

  factory ServerModel.fromEntity(ServerEntity entity) => ServerModel(
    id: entity.id,
    apiKey: entity.apiKey,
    dateAdded: entity.dateAdded,
    name: entity.name,
    password: entity.password,
    type: entity.type.index,
    url: entity.url,
    username: entity.username,
  );
}
