// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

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

String _$serverDaoHash() => r'86e521c1b112abe51c54455d500d9ac2dbe46ad9';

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

String _$serverRepositoryHash() => r'ab102df9069350cb663572ab61db40e19361b1ee';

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

String _$addServerHash() => r'34ac36ec860ecb55c34346094f8a94dad106fa62';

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

String _$deleteServerHash() => r'a1a56e20bafb51c7fef3d2aa524d0c2451d6d726';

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

String _$watchAllServersHash() => r'9c3ec553ac63abff00c6d769e58923bcbd89f206';
