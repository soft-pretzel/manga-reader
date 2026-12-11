import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/database_provider.dart';
import '../../../../core/services/local_storage_service.dart';
import '../../data/data_sources/folder_data_source.dart';
import '../../data/repositories/folder_repository_impl.dart';
import '../../domain/entities/folder.dart';
import '../../domain/repositories/folder_repository.dart';
import '../../domain/use_cases/folder_add_use_case.dart';
import '../../domain/use_cases/folder_delete_use_case.dart';
import '../../domain/use_cases/folder_watch_covers_use_case.dart';
import '../../domain/use_cases/folder_parse_use_case.dart';
import 'book_providers.dart';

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
FolderDataSource folderDataSource(Ref ref) {
  return FolderDataSource(ref.watch(databaseProvider));
}

@riverpod
FolderRepository folderRepository(Ref ref) {
  return FolderRepositoryImpl(
    bookDataSource: ref.watch(bookDataSourceProvider),
    folderDataSource: ref.watch(folderDataSourceProvider),
    localStorageService: ref.watch(localStorageServiceProvider),
  );
}

@riverpod
LocalStorageService localStorageService(Ref ref) {
  return LocalStorageService();
}

@riverpod
Future<void> parseFolder(Ref ref, Folder folder) {
  return FolderParseUseCase(ref.watch(folderRepositoryProvider))(folder);
}
