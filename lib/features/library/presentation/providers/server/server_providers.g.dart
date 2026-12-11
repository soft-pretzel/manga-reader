// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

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

String _$addServerHash() => r'b9c6e00a1e85e3adb3af790922c3e9d6bc634a00';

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

String _$deleteServerHash() => r'90af0735e42037efefc614709f5f3fe234468115';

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

@ProviderFor(serverDataSource)
final serverDataSourceProvider = ServerDataSourceProvider._();

final class ServerDataSourceProvider
    extends
        $FunctionalProvider<
          ServerDataSource,
          ServerDataSource,
          ServerDataSource
        >
    with $Provider<ServerDataSource> {
  ServerDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serverDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serverDataSourceHash();

  @$internal
  @override
  $ProviderElement<ServerDataSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ServerDataSource create(Ref ref) {
    return serverDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ServerDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ServerDataSource>(value),
    );
  }
}

String _$serverDataSourceHash() => r'320501b2955ab0f34c5642e73a93b9d2eeeb7033';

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

String _$serverRepositoryHash() => r'dbe25f47605b70a3f7d7a2bc1c9476aed1b741b5';
