import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../core/providers/database_provider.dart';
import '../../../data/repositories/folder_repository_impl.dart';
import '../../../data/sources/folder/folder_data_source.dart';
import '../../../domain/entities/folder/folder.dart';
import '../../../domain/repositories/folder_repository.dart';
import '../../../domain/usecases/folder/add_folder.dart';
import '../../../domain/usecases/folder/delete_folder.dart';
import '../../../domain/usecases/folder/get_folder_covers.dart';
import '../../../domain/usecases/folder/parse_folder.dart';
import '../book/book_providers.dart';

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
Future<List<String>> folderCovers(Ref ref, int id) {
  return GetFolderCovers(ref.watch(folderRepositoryProvider))(id);
}

@riverpod
FolderDataSource folderDataSource(Ref ref) {
  return FolderDataSource(
    ref.watch(databaseProvider),
    bookDataSource: ref.watch(bookDataSourceProvider),
  );
}

@riverpod
FolderRepository folderRepository(Ref ref) {
  return FolderRepositoryImpl(
    bookDataSource: ref.watch(bookDataSourceProvider),
    folderDataSource: ref.watch(folderDataSourceProvider),
  );
}

@riverpod
Future<void> parseFolder(Ref ref, Folder folder) {
  return ParseFolder(ref.watch(folderRepositoryProvider))(folder);
}
