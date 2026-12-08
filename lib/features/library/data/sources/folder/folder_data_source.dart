import 'dart:io';

import 'package:drift/drift.dart';
import 'package:file_picker/file_picker.dart';
import 'package:saf_util/saf_util.dart';

import '../../../../../core/database/database.dart';
import '../../../domain/entities/book/book.dart';
import '../../../domain/entities/folder/folder.dart';
import '../../../domain/entities/library_item/library_item.dart';
import '../../models/folder/folder_model.dart';
import '../../models/folder/folders_table.dart';
import '../book/book_data_source.dart';

part 'folder_data_source.g.dart';

@DriftAccessor(tables: [Folders])
class FolderDataSource extends DatabaseAccessor<Database>
    with _$FolderDataSourceMixin {
  final BookDataSource bookDataSource;

  FolderDataSource(super.attachedDatabase, {required this.bookDataSource});

  Future<FolderModel?> addFolder(FoldersCompanion folder) {
    return into(folders)
        .insertReturningOrNull(folder, mode: InsertMode.insertOrIgnore);
  }

  Future<FoldersCompanion> createFolderCompanion(
    String path,
    int? parentId,
  ) async {
    DateTime lastModified;
    String name;
    if (Platform.isAndroid) {
      final stat = (await SafUtil().stat(path, true))!;
      lastModified = DateTime.fromMillisecondsSinceEpoch(stat.lastModified);
      name = stat.name;
    } else {
      final dir = Directory(path);
      lastModified = dir.statSync().modified;
      name = path.split(Platform.pathSeparator).last;
    }
    return FoldersCompanion(
      lastModified: Value(lastModified),
      name: Value(name),
      parentId: Value.absentIfNull(parentId),
      path: Value(path),
    );
  }

  Future<int> deleteFolder(int id) async {
    return await (delete(
      folders,
    )..where((folder) => folder.id.equals(id))).go();
  }

  Future<List<String>> getFolderCovers(FolderModel folder) async {
    List<String> covers = [];
    final items = await getFolderItems(folder.id!);
    for (int i = 0; i < 3; i++) {
      final item = items.elementAtOrNull(i);
      if (item != null) {
        if (item.runtimeType == Book) {
          item as Book;
          if (item.cover == null) {
            covers.add(await bookDataSource.getBookCover(item));
          } else {
            covers.add(item.cover!);
          }
        } else {
          item as Folder;
          covers.add(
            (await getFolderCovers(FolderModel.fromEntity(item))).first,
          );
        }
      }
    }
    return covers;
  }

  Future<List<String>> getFolderFiles(String path) async {
    List<String> files;
    if (Platform.isAndroid) {
      files = (await SafUtil().list(path)).map((file) => file.uri).toList();
    } else {
      files = Directory(path)
          .listSync(followLinks: false)
          .map((file) => file.path)
          .toList();
    }
    return files;
  }

  Future<int> getFolderItemCount(String path) async {
    int itemCount;
    if (Platform.isAndroid) {
      itemCount = (await SafUtil().list(path)).length;
    } else {
      itemCount = Directory(path).listSync(followLinks: false).length;
    }
    return itemCount;
  }

  Future<List<LibraryItem>> getFolderItems(int id) async {
    return ([
      ...await bookDataSource.getBooksByFolderId(id),
      ...await (select(folders)..where((folder) => folder.parentId.equals(id)))
          .map((model) => model.toEntity())
          .get(),
    ]);
  }

  Future<String?> getFolderPath() async {
    if (Platform.isAndroid) {
      return (await SafUtil().pickDirectory(
        persistablePermission: true,
        writePermission: true,
      ))?.uri;
    } else {
      return (await FilePicker.pickDirectory())?.toString();
    }
  }

  Future<bool> isDir(String path) async {
    if (Platform.isAndroid) {
      return (await SafUtil().stat(path, null))!.isDir;
    } else {
      return await Directory(path).exists();
    }
  }

  Stream<List<Folder>> watchFoldersByParentId(int? parentId) {
    return (select(folders)..where(
          (folder) => parentId != null
              ? folder.parentId.equals(parentId)
              : folder.parentId.isNull(),
        ))
        .map((model) {
          return model.toEntity().copyWith(
            covers: getFolderCovers(model),
            itemCount: getFolderItemCount(model.path),
          );
        })
        .watch();
  }
}
