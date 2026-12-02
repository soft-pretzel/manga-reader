import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../core/database/database.dart';
import '../features/library/data/repositories/server_repository_impl.dart';
import '../features/library/data/sources/database/daos/server_dao.dart';
import '../features/library/domain/repositories/server_repository.dart';
import '../features/library/domain/usecases/add_server.dart';
import '../features/library/domain/usecases/watch_all_servers.dart';
import 'repositories/library_repository_old.dart' as old;
// import 'repositories/server_repository.dart';
import 'repositories/settings_repository.dart';
import 'services/api_client.dart';
import 'services/database_service.dart';
import 'services/local_storage_service.dart';
import 'services/shared_preferences_service.dart';
import 'services/utils_service.dart';

List<SingleChildWidget> get providers {
  return [
    Provider(create: (context) => Database()),
    Provider(create: (context) => ServerDao(context.read())),
    Provider(
      create: (context) =>
          ServerRepositoryImpl(context.read()) as ServerRepository,
    ),
    Provider(create: (context) => AddServer(context.read())),
    Provider(create: (context) => WatchAllServers(context.read())),

    Provider(create: (context) => ApiClient()),
    // Provider(create: (context) => Database()),
    Provider(create: (context) => DatabaseService()),
    Provider(create: (context) => LocalStorageService()),
    Provider(create: (context) => SharedPreferencesService()),
    Provider(create: (context) => UtilsService()),
    Provider(
      create: (context) => old.LibraryRepository(
        databaseService: context.read(),
        localStorageService: context.read(),
        utilsService: context.read(),
      ),
    ),
    Provider(
      create: (context) => SettingsRepository(
        databaseService: context.read(),
        localStorageService: context.read(),
        sharedPreferencesService: context.read(),
        utilsService: context.read(),
      ),
    ),
    // Provider(create: (context) => ServerRepository(database: context.read())),
  ];
}
