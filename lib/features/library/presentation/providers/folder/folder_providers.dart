import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../core/providers/database_provider.dart';
import '../../../../../core/services/local_storage_service.dart';
import '../../../data/data_sources/folder/folder_data_source.dart';
import '../../../data/repositories/folder_repository_impl.dart';
import '../../../domain/entities/folder/folder.dart';
import '../../../domain/repositories/folder_repository.dart';
import '../../../domain/use_cases/folder/add_folder_use_case.dart';
import '../../../domain/use_cases/folder/delete_folder_use_case.dart';
import '../../../domain/use_cases/folder/watch_folder_covers_use_case.dart';
import '../../../domain/use_cases/folder/parse_folder_use_case.dart';
import '../book/book_providers.dart';

part 'folder_providers.g.dart';

@riverpod
Future<Folder?> addFolder(Ref ref) {
  return AddFolderUseCase(ref.watch(folderRepositoryProvider))();
}

@riverpod
Future<int> deleteFolder(Ref ref, int id) {
  return DeleteFolderUseCase(ref.watch(folderRepositoryProvider))(id);
}

@riverpod
Stream<List<String?>> folderCovers(Ref ref, int id) {
  return WatchFolderCoversUseCase(ref.watch(folderRepositoryProvider))(id);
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
  return ParseFolderUseCase(ref.watch(folderRepositoryProvider))(folder);
}
