import '../../../domain/entities/folder/folder.dart';

class FolderModel {
  final int? id;
  final DateTime? lastModified;
  final DateTime dateAdded;
  final int? parentId;
  final String path;
  final String name;

  const FolderModel({
    this.id,
    this.lastModified,
    required this.dateAdded,
    this.parentId,
    required this.path,
    required this.name,
  });

  Folder toEntity() => Folder(
    id: id,
    lastModified: lastModified,
    dateAdded: dateAdded,
    parentId: parentId,
    path: path,
    name: name,
  );

  factory FolderModel.fromEntity(Folder entity) => FolderModel(
    id: entity.id,
    lastModified: entity.lastModified,
    dateAdded: entity.dateAdded,
    parentId: entity.parentId,
    path: entity.path,
    name: entity.name,
  );
}
