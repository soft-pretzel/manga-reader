import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enums/server_type.dart';
import '../../../../shared/domain/entities/library_item.dart';

part 'server.freezed.dart';

@freezed
abstract class Server extends LibraryItem with _$Server {
  const Server._();

  const factory Server({
    int? id,
    String? apiKey,
    required DateTime dateAdded,
    required String name,
    String? password,
    required ServerType type,
    required String url,
    required String? username,
  }) = _Server;
}
