import '../../../domain/entities/folder/folder.dart';

class FolderModel {
  final int? id;
  final DateTime dateAdded;
  final int? itemCount;
  final DateTime? lastModified;
  final String name;
  final int? parentId;
  final String path;

  const FolderModel({
    this.id,
    required this.dateAdded,
    this.itemCount,
    this.lastModified,
    required this.name,
    this.parentId,
    required this.path,
  });

  Folder toEntity() => Folder(
    id: id,
    dateAdded: dateAdded,
    itemCount: itemCount,
    lastModified: lastModified,
    name: name,
    parentId: parentId,
    path: path,
  );

  factory FolderModel.fromEntity(Folder entity) => FolderModel(
    id: entity.id,
    dateAdded: entity.dateAdded,
    itemCount: entity.itemCount,
    lastModified: entity.lastModified,
    name: entity.name,
    parentId: entity.parentId,
    path: entity.path,
  );
}
