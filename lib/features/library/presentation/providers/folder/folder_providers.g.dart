// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'folder_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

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

@ProviderFor(folderCovers)
final folderCoversProvider = FolderCoversFamily._();

final class FolderCoversProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<String>>,
          List<String>,
          FutureOr<List<String>>
        >
    with $FutureModifier<List<String>>, $FutureProvider<List<String>> {
  FolderCoversProvider._({
    required FolderCoversFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'folderCoversProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$folderCoversHash();

  @override
  String toString() {
    return r'folderCoversProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<String>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<String>> create(Ref ref) {
    final argument = this.argument as int;
    return folderCovers(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FolderCoversProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$folderCoversHash() => r'95cce108ece6ce81bf7d9f17185142c4a3d88217';

final class FolderCoversFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<String>>, int> {
  FolderCoversFamily._()
    : super(
        retry: null,
        name: r'folderCoversProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FolderCoversProvider call(int id) =>
      FolderCoversProvider._(argument: id, from: this);

  @override
  String toString() => r'folderCoversProvider';
}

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

String _$folderDataSourceHash() => r'd3baac77295ba36a9e3ae814775e351d3433f84a';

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

String _$folderRepositoryHash() => r'a47c223244924a1c79e3087f65e2ae417667570d';

@ProviderFor(parseFolder)
final parseFolderProvider = ParseFolderFamily._();

final class ParseFolderProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  ParseFolderProvider._({
    required ParseFolderFamily super.from,
    required Folder super.argument,
  }) : super(
         retry: null,
         name: r'parseFolderProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$parseFolderHash();

  @override
  String toString() {
    return r'parseFolderProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    final argument = this.argument as Folder;
    return parseFolder(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ParseFolderProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$parseFolderHash() => r'0fa764583510c949acae31f0f34fdf06cfb8b552';

final class ParseFolderFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<void>, Folder> {
  ParseFolderFamily._()
    : super(
        retry: null,
        name: r'parseFolderProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ParseFolderProvider call(Folder folder) =>
      ParseFolderProvider._(argument: folder, from: this);

  @override
  String toString() => r'parseFolderProvider';
}
