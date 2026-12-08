import 'package:freezed_annotation/freezed_annotation.dart';

import '../library_item/library_item.dart';

part 'server.freezed.dart';

@freezed
class Server extends LibraryItem with _$Server {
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
