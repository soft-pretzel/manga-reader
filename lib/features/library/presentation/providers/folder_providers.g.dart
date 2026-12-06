// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'folder_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(folderDao)
final folderDaoProvider = FolderDaoProvider._();

final class FolderDaoProvider
    extends $FunctionalProvider<FolderDao, FolderDao, FolderDao>
    with $Provider<FolderDao> {
  FolderDaoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'folderDaoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$folderDaoHash();

  @$internal
  @override
  $ProviderElement<FolderDao> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FolderDao create(Ref ref) {
    return folderDao(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FolderDao value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FolderDao>(value),
    );
  }
}

String _$folderDaoHash() => r'23b03673046b2654084f7d28f32279be0ac859d9';

@ProviderFor(folderDataSource)
final folderDataSourceProvider = FolderDataSourceProvider._();

final class FolderDataSourceProvider
    extends
        $FunctionalProvider<
          FolderDataSource,
          FolderDataSource,
          FolderDataSource
        >
    with $Provider<FolderDataSource> {
  FolderDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'folderDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$folderDataSourceHash();

  @$internal
  @override
  $ProviderElement<FolderDataSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FolderDataSource create(Ref ref) {
    return folderDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FolderDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FolderDataSource>(value),
    );
  }
}

String _$folderDataSourceHash() => r'52c8fe2696eba5ce548cdc6c94463f58b9858d36';

@ProviderFor(folderRepository)
final folderRepositoryProvider = FolderRepositoryProvider._();

final class FolderRepositoryProvider
    extends
        $FunctionalProvider<
          FolderRepository,
          FolderRepository,
          FolderRepository
        >
    with $Provider<FolderRepository> {
  FolderRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'folderRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$folderRepositoryHash();

  @$internal
  @override
  $ProviderElement<FolderRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FolderRepository create(Ref ref) {
    return folderRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FolderRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FolderRepository>(value),
    );
  }
}

String _$folderRepositoryHash() => r'b8f76264563da69db4553e6b2f21c98032f78261';

@ProviderFor(addFolder)
final addFolderProvider = AddFolderProvider._();

final class AddFolderProvider
    extends $FunctionalProvider<AsyncValue<Folder?>, Folder?, FutureOr<Folder?>>
    with $FutureModifier<Folder?>, $FutureProvider<Folder?> {
  AddFolderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'addFolderProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$addFolderHash();

  @$internal
  @override
  $FutureProviderElement<Folder?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Folder?> create(Ref ref) {
    return addFolder(ref);
  }
}

String _$addFolderHash() => r'371b10e61837bf5adccfad3d4d38061aca4bb30b';

@ProviderFor(deleteFolder)
final deleteFolderProvider = DeleteFolderFamily._();

final class DeleteFolderProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  DeleteFolderProvider._({
    required DeleteFolderFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'deleteFolderProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$deleteFolderHash();

  @override
  String toString() {
    return r'deleteFolderProvider'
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
    return deleteFolder(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is DeleteFolderProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$deleteFolderHash() => r'ec97202891478ba494631727bd7559f91be14145';

final class DeleteFolderFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<int>, int> {
  DeleteFolderFamily._()
    : super(
        retry: null,
        name: r'deleteFolderProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DeleteFolderProvider call(int id) =>
      DeleteFolderProvider._(argument: id, from: this);

  @override
  String toString() => r'deleteFolderProvider';
}
