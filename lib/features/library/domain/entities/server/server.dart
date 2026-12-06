import '../library_item/library_item.dart';

class Server extends LibraryItem {
  final int? id;
  final String? apiKey;
  final DateTime dateAdded;
  final String name;
  final String? password;
  final ServerType type;
  final String url;
  final String? username;

  const Server({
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
