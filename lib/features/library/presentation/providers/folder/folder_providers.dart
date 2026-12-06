import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../core/providers/providers.dart';
import '../../../data/repositories/folder_repository_impl.dart';
import '../../../data/sources/folder/folder_dao.dart';
import '../../../data/sources/folder/folder_data_source.dart';
import '../../../domain/entities/folder/folder.dart';
import '../../../domain/repositories/folder_repository.dart';
import '../../../domain/usecases/folder/add_folder.dart';
import '../../../domain/usecases/folder/delete_folder.dart';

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
FolderDao folderDao(Ref ref) {
  return FolderDao(ref.watch(databaseProvider));
}

@riverpod
FolderDataSource folderDataSource(Ref ref) {
  return FolderDataSource();
}

@riverpod
FolderRepository folderRepository(Ref ref) {
  return FolderRepositoryImpl(
    ref.watch(folderDaoProvider),
    ref.watch(folderDataSourceProvider),
  );
}
