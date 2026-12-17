import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/folder.dart';
import '../../domain/use_cases/add_folder.dart';
import '../../domain/use_cases/delete_folder.dart';
import '../../domain/use_cases/watch_folder_covers.dart';
import '../../domain/use_cases/parse_folder.dart';
import '../../providers.dart';

part 'folder_providers.g.dart';

@riverpod
Future<Folder?> addFolder(Ref ref) {
  return AddFolder(ref.watch(folderRepositoryProvider))();
}

@riverpod
Future<int> deleteFolder(Ref ref, int id) {
  return DeleteFolder(ref.watch(folderRepositoryProvider))(id);
}

@riverpod
Stream<List<String?>> folderCovers(Ref ref, int id) {
  return WatchFolderCovers(ref.watch(folderRepositoryProvider))(id);
}

@riverpod
Future<void> parseFolder(Ref ref, Folder folder) {
  return ParseFolder(ref.watch(folderRepositoryProvider))(folder);
}
