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

String _$addFolderHash() => r'b168057fb43eb11b35c783b9c80982a72295279f';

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

String _$deleteFolderHash() => r'3f24c272c07131164fc4b439519c477069da4196';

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
          AsyncValue<List<String?>>,
          List<String?>,
          Stream<List<String?>>
        >
    with $FutureModifier<List<String?>>, $StreamProvider<List<String?>> {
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
  $StreamProviderElement<List<String?>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<String?>> create(Ref ref) {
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

String _$folderCoversHash() => r'188ba7713d4abe574125c7d2570cffa5fd46d65a';

final class FolderCoversFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<String?>>, int> {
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

String _$folderDataSourceHash() => r'a2862834a500ed96d591163cf1e56c0d634c14f7';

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

String _$folderRepositoryHash() => r'a94c27711097696dcf98e827ac03a69f1331b0a6';

@ProviderFor(localStorageService)
final localStorageServiceProvider = LocalStorageServiceProvider._();

final class LocalStorageServiceProvider
    extends
        $FunctionalProvider<
          LocalStorageService,
          LocalStorageService,
          LocalStorageService
        >
    with $Provider<LocalStorageService> {
  LocalStorageServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localStorageServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localStorageServiceHash();

  @$internal
  @override
  $ProviderElement<LocalStorageService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LocalStorageService create(Ref ref) {
    return localStorageService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocalStorageService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocalStorageService>(value),
    );
  }
}

String _$localStorageServiceHash() =>
    r'b1c6d8947e9c8aba31931525dc6ba1ffb2a4c111';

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

String _$parseFolderHash() => r'9760591273055a4a6857d2e74f4fbc454f97024a';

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
