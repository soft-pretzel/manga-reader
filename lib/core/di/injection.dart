import 'package:get_it/get_it.dart';

import '../../features/library/data/data_sources/folder_data_source.dart';
import '../../features/library/data/data_sources/server_data_source.dart';
import '../../features/library/data/repositories/folder_repository_impl.dart';
import '../../features/library/data/repositories/library_item_repository_impl.dart';
import '../../features/library/domain/repositories/folder_repository.dart';
import '../../features/library/domain/repositories/library_item_repository.dart';
import '../../features/library/domain/use_cases/watch_folder_covers.dart';
import '../../features/library/domain/use_cases/watch_library_items.dart';
import '../../features/library/presentation/bloc/library_bloc.dart';
import '../../shared/data/data_sources/book_data_source.dart';
import '../database/database.dart';
import '../services/local_storage_service.dart';

final getIt = GetIt.instance;

void configureDependencies() {
  // Database
  getIt.registerSingleton<Database>(
    Database(),
    dispose: (database) => database.close(),
  );

  // Services
  getIt.registerLazySingleton<LocalStorageService>(() => LocalStorageService());

  // Data sources
  getIt.registerLazySingleton<BookDataSource>(() => BookDataSource(getIt()));
  getIt.registerLazySingleton<FolderDataSource>(
    () => FolderDataSource(getIt()),
  );
  getIt.registerLazySingleton<ServerDataSource>(
    () => ServerDataSource(getIt()),
  );

  // Repositories
  getIt.registerLazySingleton<FolderRepository>(
    () => FolderRepositoryImpl(
      bookDataSource: getIt(),
      folderDataSource: getIt(),
      localStorageService: getIt(),
    ),
  );
  getIt.registerLazySingleton<LibraryItemRepository>(
    () => LibraryItemRepositoryImpl(
      bookDataSource: getIt(),
      folderDataSource: getIt(),
      serverDataSource: getIt(),
    ),
  );

  // Use cases
  getIt.registerFactory<WatchFolderCovers>(() => WatchFolderCovers(getIt()));
  getIt.registerFactory<WatchLibraryItems>(() => WatchLibraryItems(getIt()));

  // Blocs
  getIt.registerFactory<LibraryBloc>(
    () => LibraryBloc(watchLibraryItems: getIt()),
  );
}
