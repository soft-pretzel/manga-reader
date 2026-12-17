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

String _$folderCoversHash() => r'956a44ac12bc05c44e9e308ac36ded8c6db9d8f7';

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
