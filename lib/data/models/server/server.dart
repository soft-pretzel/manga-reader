import 'package:freezed_annotation/freezed_annotation.dart';

import '../library_item.dart';

part 'server.freezed.dart';

@freezed
abstract class Server extends LibraryItem with _$Server {
  const Server._();
  const factory Server({
    required int id,
    String? apiKey,
    required DateTime dateAdded,
    required String name,
    String? password,
    required ServerType type,
    required String url,
    String? username,
  }) = _Server;
}

enum ServerType { kavita, opds, stump }
