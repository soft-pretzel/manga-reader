import 'package:freezed_annotation/freezed_annotation.dart';

import '../library_item/library_item.dart';

part 'folder.freezed.dart';

@freezed
class Folder extends LibraryItem with _$Folder {
  final int? id;
  final Future<List<String>>? covers;
  final Future<int>? itemCount;
  final DateTime? lastModified;
  final DateTime dateAdded;
  final int? parentId;
  final String path;
  final String name;

  const Folder({
    this.id,
    this.covers,
    this.itemCount,
    this.lastModified,
    required this.dateAdded,
    this.parentId,
    required this.path,
    required this.name,
  });
}
