import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/providers.dart';
import '../../data/repositories/folder_repository_impl.dart';
import '../../data/sources/database/daos/folder_dao.dart';
import '../../data/sources/folder_data_source.dart';
import '../../domain/entities/folder.dart';
import '../../domain/repositories/folder_repository.dart';
import '../../domain/usecases/folder/add_folder.dart';
import '../../domain/usecases/folder/delete_folder.dart';

part 'folder_providers.g.dart';

@riverpod
FolderDao folderDao(Ref ref) {
  final database = ref.watch(databaseProvider);
  return FolderDao(database);
}

@riverpod
FolderDataSource folderDataSource(Ref ref) {
  return FolderDataSource();
}

@riverpod
FolderRepository folderRepository(Ref ref) {
  final folderDao = ref.watch(folderDaoProvider);
  final folderDataSource = ref.watch(folderDataSourceProvider);
  return FolderRepositoryImpl(folderDao, folderDataSource);
}

@riverpod
Future<Folder?> addFolder(Ref ref) {
  return AddFolder(ref.watch(folderRepositoryProvider))();
}

@riverpod
Future<int> deleteFolder(Ref ref, int id) {
  return DeleteFolder(ref.watch(folderRepositoryProvider))(id);
}
