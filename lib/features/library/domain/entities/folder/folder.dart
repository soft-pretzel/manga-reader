import 'package:freezed_annotation/freezed_annotation.dart';

import '../library_item/library_item.dart';

part 'folder.freezed.dart';

@freezed
class Folder extends LibraryItem with _$Folder {
  final int? id;
  final Future<List<String>>? covers;
  final DateTime dateAdded;
  final Future<int>? itemCount;
  final DateTime? lastModified;
  final String name;
  final int? parentId;
  final String path;

  const Folder({
    this.id,
    this.covers,
    required this.dateAdded,
    this.itemCount,
    this.lastModified,
    required this.name,
    this.parentId,
    required this.path,
  });
}
