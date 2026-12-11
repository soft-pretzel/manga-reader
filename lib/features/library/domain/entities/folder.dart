import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../shared/domain/entities/library_item.dart';

part 'folder.freezed.dart';

@freezed
abstract class Folder extends LibraryItem with _$Folder {
  const Folder._();

  const factory Folder({
    int? id,
    List<String>? covers,
    required DateTime dateAdded,
    int? itemCount,
    required DateTime? lastModified,
    required String name,
    int? parentId,
    required String path,
  }) = _Folder;
}
