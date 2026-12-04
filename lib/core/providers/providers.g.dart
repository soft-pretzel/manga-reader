// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(database)
final databaseProvider = DatabaseProvider._();

final class DatabaseProvider
    extends $FunctionalProvider<Database, Database, Database>
    with $Provider<Database> {
  DatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'databaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$databaseHash();

  @$internal
  @override
  $ProviderElement<Database> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Database create(Ref ref) {
    return database(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Database value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Database>(value),
    );
  }
}

String _$databaseHash() => r'b15ba47445694b6249fe199bee11ee736b3a6616';

@ProviderFor(serverDao)
final serverDaoProvider = ServerDaoProvider._();

final class ServerDaoProvider
    extends $FunctionalProvider<ServerDao, ServerDao, ServerDao>
    with $Provider<ServerDao> {
  ServerDaoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serverDaoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serverDaoHash();

  @$internal
  @override
  $ProviderElement<ServerDao> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ServerDao create(Ref ref) {
    return serverDao(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ServerDao value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ServerDao>(value),
    );
  }
}

String _$serverDaoHash() => r'02476aaa481e891dfdd1899f73e325066378ae34';

@ProviderFor(serverRepository)
final serverRepositoryProvider = ServerRepositoryProvider._();

final class ServerRepositoryProvider
    extends
        $FunctionalProvider<
          ServerRepository,
          ServerRepository,
          ServerRepository
        >
    with $Provider<ServerRepository> {
  ServerRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serverRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serverRepositoryHash();

  @$internal
  @override
  $ProviderElement<ServerRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ServerRepository create(Ref ref) {
    return serverRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ServerRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ServerRepository>(value),
    );
  }
}

String _$serverRepositoryHash() => r'284465a5647a2c3722b49eecb07b1a280437a969';

@ProviderFor(addServer)
final addServerProvider = AddServerFamily._();

final class AddServerProvider
    extends $FunctionalProvider<AsyncValue<Server>, Server, FutureOr<Server>>
    with $FutureModifier<Server>, $FutureProvider<Server> {
  AddServerProvider._({
    required AddServerFamily super.from,
    required ({
      String? apiKey,
      String name,
      String? password,
      ServerType type,
      String url,
      String? username,
    })
    super.argument,
  }) : super(
         retry: null,
         name: r'addServerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$addServerHash();

  @override
  String toString() {
    return r'addServerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<Server> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Server> create(Ref ref) {
    final argument =
        this.argument
            as ({
              String? apiKey,
              String name,
              String? password,
              ServerType type,
              String url,
              String? username,
            });
    return addServer(
      ref,
      apiKey: argument.apiKey,
      name: argument.name,
      password: argument.password,
      type: argument.type,
      url: argument.url,
      username: argument.username,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is AddServerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$addServerHash() => r'ecc6aba46979b74caa7cf4eff86c7e88e273c207';

final class AddServerFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<Server>,
          ({
            String? apiKey,
            String name,
            String? password,
            ServerType type,
            String url,
            String? username,
          })
        > {
  AddServerFamily._()
    : super(
        retry: null,
        name: r'addServerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AddServerProvider call({
    String? apiKey,
    required String name,
    String? password,
    required ServerType type,
    required String url,
    String? username,
  }) => AddServerProvider._(
    argument: (
      apiKey: apiKey,
      name: name,
      password: password,
      type: type,
      url: url,
      username: username,
    ),
    from: this,
  );

  @override
  String toString() => r'addServerProvider';
}

@ProviderFor(deleteServer)
final deleteServerProvider = DeleteServerFamily._();

final class DeleteServerProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  DeleteServerProvider._({
    required DeleteServerFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'deleteServerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$deleteServerHash();

  @override
  String toString() {
    return r'deleteServerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    final argument = this.argument as int;
    return deleteServer(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is DeleteServerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$deleteServerHash() => r'bba7be90c17997d881d746e3ec3ddaa4b5ea2ac5';

final class DeleteServerFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<int>, int> {
  DeleteServerFamily._()
    : super(
        retry: null,
        name: r'deleteServerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DeleteServerProvider call(int id) =>
      DeleteServerProvider._(argument: id, from: this);

  @override
  String toString() => r'deleteServerProvider';
}

@ProviderFor(watchAllServers)
final watchAllServersProvider = WatchAllServersProvider._();

final class WatchAllServersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Server>>,
          List<Server>,
          Stream<List<Server>>
        >
    with $FutureModifier<List<Server>>, $StreamProvider<List<Server>> {
  WatchAllServersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'watchAllServersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$watchAllServersHash();

  @$internal
  @override
  $StreamProviderElement<List<Server>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Server>> create(Ref ref) {
    return watchAllServers(ref);
  }
}

String _$watchAllServersHash() => r'efa40a9d1411f120dfb3fca7fb0f5419e6995054';
