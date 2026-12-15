import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/folder.dart';
import '../../domain/use_cases/folder_add_use_case.dart';
import '../../domain/use_cases/folder_delete_use_case.dart';
import '../../domain/use_cases/folder_watch_covers_use_case.dart';
import '../../domain/use_cases/folder_parse_use_case.dart';
import '../../providers.dart';

part 'folder_providers.g.dart';

@riverpod
Future<Folder?> addFolder(Ref ref) {
  return FolderAddUseCase(ref.watch(folderRepositoryProvider))();
}

@riverpod
Future<int> deleteFolder(Ref ref, int id) {
  return FolderDeleteUseCase(ref.watch(folderRepositoryProvider))(id);
}

@riverpod
Stream<List<String?>> folderCovers(Ref ref, int id) {
  return FolderWatchCoversUseCase(ref.watch(folderRepositoryProvider))(id);
}

@riverpod
Future<void> parseFolder(Ref ref, Folder folder) {
  return FolderParseUseCase(ref.watch(folderRepositoryProvider))(folder);
}
