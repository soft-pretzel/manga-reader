import 'library_item_entity.dart';

class ServerEntity extends LibraryItemEntity {
  final int? id;
  final String? apiKey;
  final DateTime dateAdded;
  final String name;
  final String? password;
  final ServerType type;
  final String url;
  final String? username;

  const ServerEntity({
    this.id,
    this.apiKey,
    required this.dateAdded,
    required this.name,
    this.password,
    required this.type,
    required this.url,
    this.username,
  });
}

enum ServerType { kavita, opds, stump }
